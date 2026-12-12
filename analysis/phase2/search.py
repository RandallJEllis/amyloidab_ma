"""Download public study metadata to a new snapshot, without changing v0.7.0."""
import csv, json, subprocess, sys
from pathlib import Path
from urllib.parse import urlencode

agents = 'aducanumab lecanemab donanemab remternetug gantenerumab crenezumab solanezumab bapineuzumab sabirnetug trontinemab BAN2401 BIIB037 LY3002813 LY3372993 ACU193'.split()
terms = ' OR '.join(agents)
literature = f'(TITLE_ABS:({terms}) OR TITLE_ABS:("anti-amyloid" AND antibod*)) AND TITLE_ABS:alzheimer* AND TITLE_ABS:(trial* OR random* OR placebo OR phase) AND (FIRST_PDATE:[2025-08-08 TO 2026-12-12] OR CREATION_DATE:[2025-08-08 TO 2026-12-12])'
registry = {'query.cond':'Alzheimer Disease','query.intr':terms,'filter.advanced':'AREA[StudyType]INTERVENTIONAL AND AREA[DesignAllocation]RANDOMIZED','format':'json','pageSize':1000,'countTotal':'true','fields':'NCTId,BriefTitle,OverallStatus,LastUpdatePostDate,Phase,EnrollmentCount,PrimaryCompletionDate,StudyFirstPostDate,ResultsFirstPostDate'}
def fetch(url, params):
    target = url+'?'+urlencode(params)
    print(target,flush=True)
    return json.loads(subprocess.check_output(['curl','-L','--fail','-sS','--retry','2','--max-time','75',target]))
def get(source):
    if source=='registry':
        d=fetch('https://clinicaltrials.gov/api/v2/studies',registry)
        rows=[]
        for s in d['studies']:
            p=s['protocolSection']
            i,j,k=[p[x] for x in ['identificationModule','statusModule','designModule']]
            date=lambda key:j.get(key+'Struct',{}).get('date','')
            rows.append([i['nctId'],i['briefTitle'],j['overallStatus'],date('lastUpdatePostDate'),date('primaryCompletionDate'),date('resultsFirstPostDate'),'|'.join(k.get('phases',[])),k.get('enrollmentInfo',{}).get('count','')])
        assert len(rows)==d['totalCount']
        return ['id','title','status','updated','primary_completion','results_posted','phase','enrollment'],rows
    rows=[]
    params={'query':literature,'format':'json','pageSize':1000,'cursorMark':'*'}
    keys=['source','id','doi','firstPublicationDate','title','journalTitle']
    while True:
        d=fetch('https://www.ebi.ac.uk/europepmc/webservices/rest/search',params)
        rows.extend([[r.get(key,'') for key in keys] for r in d['resultList']['result']])
        if len(rows)>=d['hitCount']:break
        assert d['nextCursorMark']!=params['cursorMark']
        params['cursorMark']=d['nextCursorMark']
    assert len(rows)==d['hitCount']
    return keys,rows
if __name__=='__main__':
    source,dest=sys.argv[1:]
    assert source in ('registry','literature')
    header,rows=get(source)
    with Path(dest).open('x',encoding='utf-8',newline='') as out:
        w=csv.writer(out,lineterminator='\n');w.writerow(header);w.writerows(sorted(rows))
    print(len(rows))
