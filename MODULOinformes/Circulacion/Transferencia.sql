SELECT t.datesent, t.frombranch, t.tobranch, b.title, 
       b.author, i.barcode, i.itemcallnumber  
FROM branchtransfers t 
left join items i using (itemnumber) 
left join biblio b using (biblionumber) 
WHERE frombranch=<<Transferred FROM|branches>> 
      and t.datesent between <<Sent between (yyyy-mm-dd)|date>> and <<and (yyyy-mm-dd)|date>>
order by t.datesent