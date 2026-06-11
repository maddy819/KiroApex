--------------------------------------------------------
--  DDL for Function SHEX_NEW_EMPL_PRICE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_NEW_EMPL_PRICE" (pVoyage in VARCHAR2, pTourSubCode in VARCHAR2, pDiscRate in NUMBER,
                                               pOrigPrice in NUMBER, pCurrPrice in NUMBER, pCost in NUMBER)
   RETURN NUMBER IS


/*******************************************************************************
    Description : Compute Employee Price
    12/17/2014 Release 2.0. 18  Set employee price
  *******************************************************************************/

BEGIN

  DECLARE
    l_emp_price number;
    l_cur_price number;
    l_ori_price number;
    l_cost      number;
    l_base_price number;
    l_rate       number;
    l_final_price number;

  BEGIN

    l_rate      := pDiscRate;
    l_cur_price := nvl(pCurrPrice, 0);
    if nvl(pOrigPrice,0)=0 then
      l_ori_price := pCurrPrice;
    else
      l_ori_price := pOrigPrice;
    end if;
    if nvl(pCost,0)=0 then
      l_cost := nvl(pCurrPrice, 0);
    else
      l_cost := pCost;
    end if;

    ---l_base_price := least(l_ori_price, pCurrPrice);  rnp disabled 2/11/2025	
		l_base_price := pCurrPrice;
    l_emp_price  := round(l_base_price * ((100 - l_rate) / 100));

    if l_emp_price < l_cost then
     ---l_final_price := pCost;  rnp disabled 2/11/2025	
       l_final_price := l_base_price;
    else
       l_final_price := l_emp_price;
    end if;

    return(l_final_price);

 exception

    when others then
     shex_exception_handler_PKG.log_error('SHEX_NEW_EMPL_PRICE_FNC',
                                       'shex_new_empl_price'||
                                       pTourSubCode||' '||to_char(pDiscRate,'999.99')||' '||to_char(pCurrPrice,'999,990.00'),
                                       sqlcode,
                                       sqlerrm,
      'Error in shex_new_empl_price fnc. Cannot determine the price. Used the current price instead ...','NOSENDEMAIL');
      return(pCurrPrice);
  END;

END SHEX_NEW_EMPL_PRICE;

/
