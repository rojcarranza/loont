// Dev-only: compiles component sources in-browser when _ds_bundle.js is not built yet.
(function(){
var base = document.currentScript.getAttribute('data-base') || '../';
var files = ['core/Icon','core/Button','core/IconButton','core/Wordmark','core/AppIcon','display/Pill','display/MatchDot','display/Money','display/PriceAge','forms/SearchField','forms/TextField','forms/QuantityStepper','forms/Switch','forms/Segmented','forms/CheckRow','forms/ChoiceRow','lists/GroupedSection','lists/ListRow','verdict/VerdictCard','verdict/StrategyRow','verdict/StoreRow','verdict/SavingsHero','verdict/InsightRow','feedback/Notice','feedback/Sheet','navigation/NavBar','navigation/TabBar','charts/StoreBars','charts/ThresholdMeter','charts/SavingsBars','charts/WeekStrip'];
var xhrText = function(u){var x=new XMLHttpRequest();x.open('GET',u,false);x.send();return x.responseText;};
var src = 'var useState=React.useState;\n';
var names = [];
files.forEach(function(f){
  var t = xhrText(base+'components/'+f+'.jsx');
  var local=[];
  t = t.replace(/^import[^\n]*\n/gm,'').replace(/export (function|const) (\w+)/g,function(m,k,n){names.push(n);local.push(n);return k+' '+n;});
  src += 'var _m_'+local[0]+'=(function(){'+t+'\nreturn {'+local.join(',')+'};})();\nvar '+local.map(function(n){return n+'=_m_'+local[0]+'.'+n;}).join(',')+';\n';
});
src += 'window.LoontDesignSystem_9ff2fe={'+names.join(',')+'};';
var out = Babel.transform(src,{presets:['react']}).code;
(0,eval)(out);
})();
