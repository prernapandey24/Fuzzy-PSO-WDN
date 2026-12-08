function [q] = prob12CM(x)
% for vertex method
% path(path,'c:\Program Files(x86)\matlab\R2010a\extern\examples\shrlib')
path(path,'C:\Program Files (x86)\MATLAB\R2014a\extern\examples\shrlib')
loadlibrary('epanet2','epanet2');
calllib('epanet2','ENopen','Revelli12_CM.inp','report46.rpt','');
calllib('epanet2','ENsetlinkvalue',1,2,x(1));
calllib('epanet2','ENsetlinkvalue',2,2,x(2));
calllib('epanet2','ENsetlinkvalue',3,2,x(3));
calllib('epanet2','ENsetlinkvalue',4,2,x(4));
calllib('epanet2','ENsetlinkvalue',5,2,x(5));
calllib('epanet2','ENsetlinkvalue',6,2,x(6));
calllib('epanet2','ENsetlinkvalue',7,2,x(7));
calllib('epanet2','ENsetlinkvalue',8,2,x(8));
calllib('epanet2','ENsetlinkvalue',9,2,x(9));
calllib('epanet2','ENsetlinkvalue',10,2,x(10));
calllib('epanet2','ENsetlinkvalue',11,2,x(11));
calllib('epanet2','ENsetlinkvalue',12,2,x(12));
calllib('epanet2','ENsolveH');
%calllib('epanet2','ENsolveQ');
calllib('epanet2','ENreport');
% [a he2]=calllib('epanet2','ENgetnodevalue',1,11,0);
% [a he7]=calllib('epanet2','ENgetnodevalue',6,11,0);
% [a he9]=calllib('epanet2','ENgetnodevalue',8,11,0);
% h2=double(he2);
% h7=double(he7);
% h9=double(he9);
% [a qu2]=calllib('epanet2','ENgetlinkvalue',2,8,0);
[a qu6]=calllib('epanet2','ENgetlinkvalue',6,8,0);
% [a qu7]=calllib('epanet2','ENgetlinkvalue',7,8,0);
% [a qu9]=calllib('epanet2','ENgetlinkvalue',9,8,0);
% [a qu12]=calllib('epanet2','ENgetlinkvalue',12,8,0); 
% q2=double(qu2);
q6=double(qu6);
% q7=double(qu7);
% q9=double(qu9);
% q12=double(qu12);
% h=[he2 he3 he4 he5 he6 he7 he8 he9];
% q=[qu1 qu2 qu3 qu4 qu5 qu6 qu7 qu8 qu9 qu10 qu11 qu12];
% h=[he2 he7 he9];
% q=[qu2 qu6 qu12];
q=[-qu6];
% h=[-he9];
% q=[-abs(qu6)];
 calllib('epanet2','ENclose');  

