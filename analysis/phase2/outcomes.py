"""Extract aggregate outcome cells with source group IDs, preserving native units."""
import csv, re, sys
from pathlib import Path
from search import fetch

def extract(nct):
    study=fetch('https://clinicaltrials.gov/api/v2/studies/'+nct,{'format':'json'})
    assert study['protocolSection']['identificationModule']['nctId']==nct
    updated=study['protocolSection']['statusModule']['lastUpdatePostDateStruct']['date']
    for number,outcome in enumerate(study['resultsSection']['outcomeMeasuresModule']['outcomeMeasures'],1):
        if not re.search(r'amyloid|ARIA|CDR|ADCS|Centiloid|positron emission|dementia rating|daily living|iADRS|ADAS',outcome['title'],re.I): continue
        if 'classes' not in outcome:
            yield [nct,updated,number,outcome['title'],outcome.get('timeFrame'),outcome.get('populationDescription')]+[None]*12+[outcome.get('reportingStatus'),None]
            continue
        denom={c['groupId']:c['value'] for d in outcome.get('denoms',[]) if d['units'].lower()=='participants' for c in d['counts']}
        groups={g['id']:g['title'] for g in outcome['groups']}
        for block in outcome['classes']:
            for category in block['categories']:
                for cell in category['measurements']:
                    yield [nct,updated,number,outcome['title'],outcome.get('timeFrame'),outcome.get('populationDescription'),outcome.get('paramType'),outcome.get('unitOfMeasure'),outcome.get('dispersionType'),block.get('title'),category.get('title'),cell['groupId'],groups[cell['groupId']],cell.get('value'),cell.get('spread'),cell.get('lowerLimit'),cell.get('upperLimit'),cell.get('comment'),outcome.get('reportingStatus'),denom.get(cell['groupId'])]

if __name__=='__main__':
    rows=[row for nct in sys.argv[2:] for row in extract(nct)]
    with Path(sys.argv[1]).open('x',encoding='utf-8',newline='') as out:
        w=csv.writer(out,lineterminator='\n')
        w.writerow('id updated outcome title timeframe population parameter units dispersion class category group arm value spread lower upper comment reporting_status outcome_group_n'.split())
        w.writerows(rows)
