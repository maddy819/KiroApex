--------------------------------------------------------
--  DDL for Procedure CREATE_PRICING_CODE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."CREATE_PRICING_CODE" is

begin

declare

   cTrade varchar2(50);
   cSeason varchar2(50);
   p_trade varchar2(50);
   p_season varchar2(50);
   ntlen number;
   nslen number;
   tctr number;
   sctr number;
   tstart number;
   sstart number;

begin
   p_trade:='A:CC:S';
   p_season:='W:S';
   tctr:=0;
   sctr:=0;
   tstart:=1;
   sstart:=1;
   ntlen:=length(p_trade);
   nslen:=length(p_season);

   for i in 1..ntlen loop
       tctr:=tctr+1;
       cTrade:=substr(p_trade,tstart,instr(p_trade,':',1,1)-1);
       ntlen:=instr(p_trade,':',1,tctr);
       tstart:=instr(p_trade,':',1,tctr)+1;

       if nvl(ntlen,0) = 0 then
          exit;
       end if;

       for j in 1.. nslen loop
           sctr:=sctr+1;
           cSeason:=substr(p_season,sstart,instr(p_season,':',1,1)-1);
           nslen:=instr(p_season,':',1,sctr);
           sstart:=instr(p_season,':',1,sctr)+1;

           dbms_output.put_line('4'||cTrade||cSeason);

           if nvl(nslen,0) = 0 then
              sctr:=0;
              sstart:=1;
              nslen:=instr(p_season,':',1,1);
              exit;
           end if;

       end loop;

   end loop;
end;

end create_pricing_code;

/
