
function [q]= prob5(x)
path(path,'C:\Program Files (x86)\MATLAB\R2014a\extern\examples\shrlib')
loadlibrary('epanet2','epanet2');
calllib('epanet2','ENopen','Revelli.inp','report41.rpt','');
calllib('epanet2','ENsetlinkvalue',1,2,x(1));
calllib('epanet2','ENsetlinkvalue',2,2,x(2));
calllib('epanet2','ENsetlinkvalue',3,2,x(3));
calllib('epanet2','ENsetlinkvalue',4,2,x(4));
calllib('epanet2','ENsetlinkvalue',5,2,x(5));
calllib('epanet2','ENsolveH');
calllib('epanet2','ENreport');
% [a he2]=calllib('epanet2','ENgetnodevalue',1,10,0);
% [a he3]=calllib('epanet2','ENgetnodevalue',2,10,0);
% [a he4]=calllib('epanet2','ENgetnodevalue',3,10,0);
% h2=double(he2);
% h3=double(he3);
% h4=double(he4);
% [a nd2]=calllib('epanet2','ENgetnodevalue',1,9,0);
% [a nd3]=calllib('epanet2','ENgetnodevalue',2,9,0);
% [a nd4]=calllib('epanet2','ENgetnodevalue',3,9,0);
% N2=double(nd2);
% N3=double(nd3);
% N4=double(nd4);
% [a qu1]=calllib('epanet2','ENgetlinkvalue',1,8,0);
% [a qu2]=calllib('epanet2','ENgetlinkvalue',2,8,0);
[a qu3]=calllib('epanet2','ENgetlinkvalue',3,8,0);
% [a qu4]=calllib('epanet2','ENgetlinkvalue',4,8,0);
% [a qu5]=calllib('epanet2','ENgetlinkvalue',5,8,0);
% q1=double(qu1);
% q2=double(qu2);
q3=double(qu3);
% q4=double(qu4);
% q5=double(qu5);
%  h=[-he3];
q=[qu3];
 calllib('epanet2','ENclose');  

 
