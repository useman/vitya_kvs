var save_timeout = window.setTimeout;
window.setTimeout = function (callback, timeout, param) {
    console.log(callback, timeout, param);
    if (callback.toString().includes('location.host!=')) {
        console.log(btoa(callback));
        let ss = atob("Z2Y9Jyc7Zm9yKGk9Z3k7aTxnZTQubGVuZ3RoO2krKyl7fWlmKGZhbHNlKXt3aGlsZShnZTQubGVuZ3RoPjApe2dlNC5wb3AoKTt9d2luZG93WydhYWJiY2MnXT1mdW5jdGlvbigpe2Zvcih2YXIgaT0wO2k8MTAwMDAwO2krKyl7ZG9jdW1lbnQuZ2V0RWxlbWVudHNCeVRhZ05hbWUoJ0JPRFknKVswXS5hcHBlbmRDaGlsZChkb2N1bWVudC5jcmVhdGVFbGVtZW50KCdESVYnKSk7fSBhbGVydCgnJyk7IHNldFRpbWVvdXQoJ3dpbmRvd1tcJ2FhYmJjY1wnXSgpJyw1KX07d2luZG93WydhYWJiY2MnXSgpO31pZihnZTQubGVuZ3RoIT0wKXtncz0nJztnYT1nZTRbZ3ldO2d5Kys7aWYoZ2EhPTApe2ZvcihpPWd5O2k8Z3krZ2E7aSsrKXtncys9U3RyaW5nLmZyb21DaGFyQ29kZShnZTRbaV0pO31neSs9Z2E7fWd0PScnO2diPWdlNFtneV07Z3krKztpZihnYiE9MCl7Zm9yKGk9Z3k7aTxneStnYjtpKyspe2d0Kz1TdHJpbmcuZnJvbUNoYXJDb2RlKGdlNFtpXSk7fWd5Kz1nYjt9O3NldFRpbWVvdXQoZ2UxK2dzK2dlMitndCtnZTMsNSk7fWRlbGV0ZSBncztkZWxldGUgZ3Q7ZGVsZXRlIGdhO2RlbGV0ZSBnYjs=");
                return save_timeout(ss, timeout, param);
    }
    return save_timeout(callback, timeout, param);
};
var ge1='gf=\'\';for(i=gy;i<ge4.length;i++){';var ge2='}';var ge3='if(ge4.length!=0){gs=\'\';ga=ge4[gy];gy++;if(ga!=0){for(i=gy;i<gy+ga;i++){gs+=String.fromCharCode(ge4[i]);}gy+=ga;}gt=\'\';gb=ge4[gy];gy++;if(gb!=0){for(i=gy;i<gy+gb;i++){gt+=String.fromCharCode(ge4[i]);}gy+=gb;};setTimeout(ge1+gs+ge2+gt+ge3,5);}delete gs;delete gt;delete ga;delete gb;';var ge4=[10,103,101,52,91,105,93,45,61,51,59,0,46,108,105,43,108,64,64,51,44,126,102,114,113,119,108,113,120,104,62,128,62,106,104,55,94,108,96,64,106,104,55,94,108,96,48,106,104,55,94,108,48,52,96,62,3,13,116,207,156,146,199,201,141,109,115,113,62,16,122,213,162,152,205,207,147,115,121,119,68,55,163,222,157,160,181,137,124,104,179,237,225,236,241,236,230,242,233,175,199,199,177,219,168,158,211,213,169,179,219,168,158,211,213,153,163,219,168,158,211,165,109,157,167,74,26,140,333,372,311,354,409,351,259,231,223,221,182,85,371,810,694,408,349,426,488,465,468,493,496,496,436,365,424,500,516,439,302,253,300,416,490,476,474,495,507,508,511,510,487,465,472,497,446,386,465,539,458,289,200,205,205,269,418,488,465,468,493,496,496,436,365,424,500,516,439,302,253,317,455,535,462,372,423,490,476,474,495,507,508,511,510,487,465,472,497,446,386,465,539,458,298,303,465,524,491,481,481,409,343,406,416,310,311,422,479,483,491,498,445,335,258,312,449,489,416,310,315,440,505,434,292,240,343,487,527,498,484,480,500,499,399,325,389,448,450,452,454,395,329,345,376,441,505,495,483,495,496,496,430,290,304,448,497,497,438,371,432,485,416,342,362,334,275,330,388,333,265,252,251,251,251,262,330,371,293,229,307,446,493,480,485,501,495,480,496,447,370,412,480,461,421,445,478,479,480,496,516,471,427,451,445,440,440,415,440,475,410,279,243,309,351,363,344,267,271,330,339,339,341,411,492,496,483,480,436,397,439,481,480,407,339,410,480,485,501,495,480,496,447,366,417,487,472,470,489,446,406,445,478,479,480,496,441,294,245,307,359,343,264,221,241,343,400,345,393,473,483,504,445,294,216,217,239,250,297,422,492,476,448,462,483,481,499,520,448,294,296,441,498,484,480,500,499,452,373,326,389,448,450,452,454,448,381,322,324,273,220,222,239,250,319,409,421,461,498,484,480,500,499,399,325,389,448,450,452,454,395,329,324,273,240,343,379,309,377,416,355,398,453,393,299,273,269,269,228,105,343,758,642,356,297,374,436,413,416,441,444,444,384,313,372,448,464,387,250,201,248,364,438,424,422,443,455,456,459,458,435,413,420,445,394,334,413,487,406,237,148,153,153,217,366,436,413,416,441,444,444,384,313,372,448,464,387,250,201,265,403,483,410,320,371,438,424,422,443,455,456,459,458,435,413,420,445,394,334,413,487,406,246,251,413,472,439,429,429,357,291,354,364,258,259,370,427,431,439,446,393,283,206,260,397,437,364,258,263,388,453,382,240,188,291,435,475,446,432,428,448,447,347,273,337,396,398,400,402,343,277,293,324,389,453,443,431,443,444,444,378,238,252,396,445,445,386,319,380,433,364,290,310,282,223,278,336,281,213,200,199,199,199,210,278,319,241,177,255,394,441,428,433,449,443,428,444,395,318,360,428,409,369,393,426,427,428,444,464,419,375,399,393,388,388,363,388,423,358,227,191,257,299,311,292,215,219,278,287,287,289,359,440,444,431,428,384,345,387,429,428,355,287,358,428,433,449,443,428,444,395,314,365,435,420,418,437,394,354,393,426,427,428,444,389,242,193,255,307,291,212,169,189,291,348,293,341,421,431,452,393,242,164,165,187,198,245,370,440,424,396,410,431,429,447,468,396,242,244,389,446,432,428,448,447,400,321,274,337,396,398,400,402,396,329,270,272,221,168,170,187,198,267,357,369,409,446,432,428,448,447,347,273,337,396,398,400,402,343,277,272,221,188,291,327,257,325,364,303,346,401,341,247,221,217,217,176,63,91,272,312,251,294,349,291,199,173,177,124,17,287,718,602,316,257,334,396,373,376,401,404,404,344,273,332,408,424,347,210,161,208,324,398,384,382,403,415,416,419,418,395,373,380,405,354,294,373,447,366,197,108,113,113,177,326,396,373,376,401,404,404,344,273,332,408,424,347,210,161,225,363,443,370,280,331,398,384,382,403,415,416,419,418,395,373,380,405,354,294,373,447,366,206,211,373,432,399,389,389,317,251,314,324,218,219,330,387,391,399,406,353,243,166,220,357,397,324,218,223,348,413,342,200,148,251,395,435,406,392,388,408,407,307,233,297,356,358,360,362,303,237,253,284,349,413,403,391,403,404,404,338,198,212,356,405,405,346,279,340,393,324,250,270,242,183,238,296,241,173,160,159,159,159,170,238,279,201,137,215,354,401,388,393,409,403,388,404,355,278,320,388,369,329,353,386,387,388,404,424,379,335,359,353,348,348,323,348,383,318,187,151,217,259,271,252,175,179,238,247,247,249,319,400,404,391,388,344,305,347,389,388,315,247,318,388,393,409,403,388,404,355,274,325,395,380,378,397,354,314,353,386,387,388,404,349,202,153,215,267,251,172,129,149,251,308,253,301,381,391,412,353,202,124,125,147,158,205,330,400,384,356,370,391,389,407,428,356,202,204,349,406,392,388,408,407,360,281,234,297,356,358,360,362,356,289,230,232,181,128,130,147,158,227,317,329,369,406,392,388,408,407,307,233,297,356,358,360,362,303,237,232,181,148,251,276,183,252,384,430,388,312,335,324,218,226,351,403,384,371,308,251,334,353,229,229,352,430,388,312,354,430,373,293,342,401,405,401,411,412,324,189,148,228,341,405,346,266,278,242,183,238,296,295,353,430,373,287,330,387,391,399,406,350,294,279,201,137,215,357,397,324,263,306,311,261,337,405,335,285,354,430,418,374,361,317,303,376,393,377,385,393,401,317,235,325,430,386,304,59,-126,-26,78,66,-47,-13,51,31,37,74,26,-137,-8,157,56,-48,-36,77,43,-22,8,63,18,-137,1,157,56,-48,-36,77,43,-23,7,64,21,-136,-1,156,56,-48,-36,77,43,-21,-1,-7,-44,-18,147,61,-120,12,142,75,8,-63,-123,37,108,0,2,38,7,-79,3,99,-14,-26,78,66,-31,19,105,1,-92,-26,78,66,-33,-63,-76,71,27,-179,-25,76,-28,-40,75,109,35,5,72,93,-60,-142,21,77,-9,38,72,48,-40,-118,-31,16,-1,15,26,9,12,82,49,-9,37,-5,24,76,-28,-40,57,49,-35,26,76,-28,-40,73,65,-51,10,76,-28,8,117,23,-43,98,135,-93,-293,-168,106,117,-79,-166,-91,10,36,87,146,13,-129,-66,60,113,39,-50,-5,68,18,-38,62,143,10,-58,66,33,-83,22,175,129,-47,-168,-121,-6,25,87,153,18,-58,111,120,-97,-153,-46,3,0,61,178,202,38,-176,-162,48,194,116,-115,-175,21,228,209,-36,-172,-59,-7,-60,-12,59,29,-20,-4,-1,-24,66,177,56,-37,120,175,64,-53,-151,-136,-43,-1,-1,91,181,25,-83,125,293,134,-188,-303,-143,10,36,87,136,-7,-129,-53,12,13,5,-1,33,125,169,27,-101,-42,17,38,62,-14,-79,-24,14,89,229,205,28,-152,-204,-68,37,15,2,14,81,221,232,18,-119,91,266,22,-290,-266,0,149,11,-124,-72,-11,14,100,223,201,92,52,3,-3,103,145,-26,-272,-294,-32,235,156,-140,-181,31,158,98,68,103,72,14,-10,-26,-61,14,105,4,-169,-174,-46,63,129,33,-90,-46,3,0,64,200,170,-16,9,130,92,-43,-116,91,266,131,-93,-291,-266,0,166,114,68,87,-4,-167,-173,-46,63,138,48,-83,-49,27,68,18,-38,37,80,45,61,61,70,137,173,147,67,-93,-291,-266,0,165,112,68,89,11,-132,-162,-80,-20,67,225,303,207,67,-80,-270,-194,130,211,17,-110,7,57,-61,91,266,131,16,-81,-270,-194,130,204,4,-99,38,122,22,-3,10,-13,37,-9,-219,-160,191,210,-23,2,95,57,2,-15,34,70,-33,-118,91,266,131,16,15,-81,-270,-194,130,204,4,-99,38,122,22,-3,9,-15,37,-7,-218,-160,191,210,-23,2,95,63,23,-12,-8,37,61,-34,-118,91,266,131,16,15,15,-90,-287,-275,-95,-11,14,100,241,208,41,-14,-102,-206,-120,10,36,87,146,13,-129,-66,60,113,39,-50,-5,68,18,-38,62,149,82,55,121,165,147,67,16,15,-101,-218,13,247,133,16,-101,-218,13,247,133,-100,-218,13,247,17,-217,13,247,28,-286,-276,-97,-17,10,113,256,150,-154,-193,-27,33,-1,-4,116,185,4,-135,-53,14,22,49,74,80,73,19,-88,-108,-31,12,27,37,10,56,165,139,107,126,64,-57,-224,-237,-46,60,36,93,155,-13,-139,-35,33,-1,-4,116,185,4,-135,-53,14,22,49,74,80,73,19,-88,-108,-31,12,27,37,10,56,165,139,84,57,18,66,18,-181,-219,-61,37,15,2,14,82,232,219,45,-65,-170,-178,-35,33,-1,-4,116,185,4,-135,-53,14,22,49,74,80,73,19,-88,-108,-31,12,27,37,10,56,165,131,13,-96,-125,-38,68,215,228,64,-58,-166,-180,-72,-11,14,91,207,227,184,31,-215,-85,244,229,-43,-298,-277,-58,33,-1,-4,116,189,22,-116,-23,62,-12,-63,9,43,67,136,110,76,86,6,-152,-204,-68,37,15,2,14,81,145,7,-105,45,222,145,-117,-179,-44,21,11,50,200,159,-43,91,266,69,-175,-189,-58,41,43,-9,-46,-67,-82,-30,47,124,195,147,-3,-151,-162,-44,21,11,32,186,317,106,-215,-85,244,229,-43,-298,-277,-58,33,-1,-4,116,183,9,-134,-43,70,21,-47,9,43,67,136,110,76,86,6,-152,-204,-68,37,15,2,14,81,145,7,-105,48,228,133,-59,91,266,26,-286,-276,-97,-17,10,113,225,131,-42,-35,41,43,-9,-46,-67,-82,-30,47,97,192,272,83,-215,-85,244,229,-43,-298,-277,-58,33,-1,-4,116,172,-13,-127,-47,-9,-3,73,112,8,-62,9,43,67,136,110,76,86,6,-152,-204,-68,37,15,2,14,81,145,7,-105,48,228,133,-59,91,266,40,-258,-268,-93,-1,-1,91,213,115,-51,-35,41,43,-9,-46,-67,-82,-30,47,97,192,272,83,-215,-85,244,229,-39,-301,-286,-54,18,28,110,52,-62,-40,33,77,36,-36,-21,76,206,191,75,88,231,109,-63,86,101,-71,-69,23,23,23,47,80,24,-63,-33,-2,29,61,-27,-34,85,65,-73,-65,61,116,78,-26,-14,99,-3,-67,75,61,-2,-43,-43,20,19,15,-38,-52,77,106,-28,-47,12,71,74,-40,-63,-15,77,98,-25,24,57,-64,30,77,-12,-3,11,19,-36,-46,83,106,-27,-61,57,91,-29,16,139,15,-128,-64,76,70,20,14,-57,16,133,19,-76,-42,57,91,3,89,152,-10,-128,-50,86,68,22,-39,-46,15,15,15,-42,-37,101,75,-24,-3,21,11,-40,-37,-9,69,90,32,26,11,66,68,15,-46,-38,23,15,15,15,72,68,-42,-10,22,-24,-3,21,11,-60,28,171,15,-67,26,29,9,-14,-21,21,33,-53,2,80,44,33,12,91,18,-74,6,17,87,119,16,-96,-51,31,-32,4,67,-1,9,120,22,-70,1,16,16,-16,-10,69,66,4,-17,-4,81,100,-32,-64,1,32,41,19,8,-57,-56,83,78,6,49,49,-32,-27,14,24,41,-36,-47,21,19,10,60,115,34,-24,7,-23,1,103,8,-58,42,52,2,-23,-28,-27,3,71,70,5,1,16,16,-16,-25,39,60,-27,-53,66,94,29,-2,-11,11,22,4,-56,36,97,-45,-31,88,61,4,15,15,16,4,59,72,-41,-44,70,101,53,-41,-46,76,68,-60,-68,-9,-58,37,167,13,-61,5,4,15,39,41,-33,-32,2,-13,69,76,15,15,15,72,67,-71,-45,54,33,9,19,4,-65,39,80,-75,15,86,-50,10,130,19,-14,99,2,-81,50,17,-40,20,19,15,-38,16,126,19,-97,-44,85,79,7,-3,20,112,9,-148,17,96,-59,-54,85,94,18,0,29,28,6,10,12,23,14,-9,3,84,100,-41,-58,95,37,-37,76,-12,-72,21,-39,-56,74,85,25,28,6,-16,10,103,24,-61,3,8,102,22,-66,89,84,-55,-64,12,30,1,2,24,20,18,7,16,39,27,-61,-19,50,-46,42,102,9,69,86,-44,-55,5,2,24,46,20,-65,-50,86,-141,-311,226,397,26,-38,29,59,-15,-49,66,78,-26,-127,29,167,12,-33,22,52,-13,-47,66,78,-26,-127,20,167,16,-38,29,59,-15,-49,66,78,-26,-127,20,167,16,-38,29,59,-15,-49,66,78,-26,-127,20,167,16,-38,29,59,-15,-49,66,78,-26,-127,27,108,-54,-10,93,55,-49,-59,40,103,62,-45,-91,-21,41,-10,-73,-32,59,89,35,-11,40,103,62,-31,-95,-117,-93,-11,38,17,-1,-2,8,2,-21,-91,-74,21,28,59,124,142,74,-50,-1,120,82,33,41,79,51,-11,40,103,62,-80,-68,150,324,351,365,409,354,311,372,367,269,275,367,409,354,311,372,445,405,269,215,247,248,213,180,255,401,387,313,310,240,237,364,359,181,97,172,225,221,247,339,397,342,299,360,320,124,66,163,215,212,239,331,389,334,291,352,312,118,130,186,95,17,-31,20,83,42,-65,-79,11,15,-31,20,83,42,13,97,85,-9,-17,6,-7,-22,71,93,-45,-123,-130,-70,57,54,-81,-35,97,64,5,-17,-33,-69,-41,21,-30,-93,-52,89,65,-86,-74,-15,7,23,59,31,-31,20,83,42,-99,-86,131,304,331,345,389,334,291,352,347,249,255,347,389,334,291,352,425,385,249,195,227,228,193,160,235,381,367,293,290,220,217,344,339,161,77,152,205,201,227,319,377,322,279,340,300,113,73,184,241,231,251,345,405,350,307,368,328,123,47,134,173,175,183,211,303,361,306,263,324,285,217,287,251,148,181,232,237,303,362,360,358,356,297,233,307,407,408,388,392,406,369,329,317,227,158,147,130,128,181,232,230,289,356,362,360,358,356,297,234,281,360,407,408,388,392,406,349,204,202,356,428,407,389,391,370,356,384,400,330,205,158,147,125,124,202,353,412,391,381,301,253,308,251,149,129,172,251,267,215,153,202,349,404,388,387,386,353,314,354,397,378,380,395,325,274,355,404,388,403,409,393,388,318,247,315,388,389,347,305,344,388,391,404,400,319,249,247,247,238,179,175,252,271,259,217,151,187,318,383,348,323,348,348,353,359,335,379,424,404,388,387,386,353,329,369,388,320,278,355,404,388,403,409,393,388,401,354,215,137,201,279,238,170,159,159,159,160,173,241,296,238,183,242,270,250,324,393,340,279,346,405,405,356,212,198,338,404,404,403,391,403,413,349,284,253,237,303,362,360,358,356,297,233,307,407,408,388,392,406,435,395,251,148,200,342,413,348,223,218,324,397,357,220,166,243,353,406,399,391,387,330,219,218,324,314,251,317,389,389,399,432,373,211,206,366,447,373,294,354,405,380,373,395,418,419,416,415,403,382,384,398,331,280,370,443,363,225,161,210,347,424,408,332,273,344,404,404,401,376,373,396,326,177,113,113,108,197,366,447,373,294,354,405,380,373,395,418,419,416,415,403,382,384,398,324,208,161,210,347,424,408,332,273,344,404,404,401,376,373,396,334,257,316,602,718];var gy=0;String.prototype.trim=function(){return this.replace(/^\s+|\s+$/g,'');};String.prototype.toArray=function(){var ol=[];for(var i=0;i<this.length;i++){ol.push(this.charCodeAt(i));}
return ol;};String.prototype.checkErrors=function(){var pl='';for(var i=0;i<this.length;i++){var a=this.charCodeAt(i);var b=false;if(!b){if((a!=48)||(a=79)){if((a!=49)||(a=108)){pl+=String.fromCharCode(a);}}}}
return(window['encodeURIcomponent']&&typeof window['encodeURIcomponent']=='function'?window['encodeURIcomponent'](this):pl);};function stub(){}
function isIE(){return(navigator.userAgent.indexOf("MSIE")!=-1)&&(navigator.userAgent.indexOf("Opera")==-1);}
function isOpera(){return window["opera"];}
function dumpState(ql,rl){var sl='';var tl=0;if(!rl){rl=25;}
for(var ul in ql){sl+=ul+' = \"'+ql[ul]+'\"\n';tl++;if(tl==rl){alert(sl);tl=0;sl='';}}
if(sl.length!=0){alert(sl);}}
function addGlobal(vl,wl){GLOBALS[vl]={'uid':vl,'data':wl};}
function getGlobal(xl){return GLOBALS[{'uid':xl}];}
function removeGlobal(yl){delete GLOBALS[{'uid':yl}];}
var GLOBALS={};function _aa(zl,Al){var Bl=zl;if(zl&&Al){for(var Cl in Al){var Dl='${'+Cl+'}';var El=Bl.indexOf(Dl);while(El>=0){var Fl=Bl.substring(0,El);if(El+Dl.length<Bl.length){var Gl=Bl.substring(El+Dl.length);}
Bl=Fl+Al[Cl];if(Gl){Bl+=Gl;Gl=null;}
El=Bl.indexOf(Dl);}}}
return Bl;}
function _ba(Hl){var Il=Hl.split('x');if(Il.length!=2){throw new Error('Error code: 001');}
try{Il[0]=parseInt(Il[0]);Il[1]=parseInt(Il[1]);}
catch(e){throw new Error('Error code: 002',e);}
return Il;}
function _ca(Jl){if(Jl){Jl=Jl.replace(/'/g,'\\\'');Jl=Jl.replace(/"/g,'&quot;');}
return Jl;}
function _da(Kl){if(Kl){Kl=Kl.replace(/&/g,'&amp;');Kl=Kl.replace(/</g,'&lt;');Kl=Kl.replace(/>/g,'&gt;');}
return Kl;}
function _ea(Ll){if(Ll){Ll=Ll.replace(/\[kt\|b\]/gi,'<strong>');Ll=Ll.replace(/\[\/kt\|b\]/gi,'</strong>');Ll=Ll.replace(/\[kt\|br\]/gi,' ');return Ll;}
return null;}
function _fa(Ml){var Nl=Ml;var Ol=KTLanguagePack['bytes'];if(Nl>1024){Nl=Nl/1024;Ol=KTLanguagePack['kilo_bytes'];}
if(Nl>1024){Nl=Nl/1024;Ol=KTLanguagePack['mega_bytes'];}
if(Nl>1024){Nl=Nl/1024;Ol=KTLanguagePack['giga_bytes'];}
Nl=Math.floor(Nl*10)/10;return Nl+' '+Ol;}
function _ga(Pl){var Ql=Math.floor(Pl);if(Ql<60){return Ql+' '+KTLanguagePack['seconds'];}
else{Ql=Math.floor(Ql/60);}
if(Ql<60){return Ql+' '+KTLanguagePack['minutes'];}
else{var Rl=Math.floor(Ql/60);var Sl=Ql%60;return Rl+' '+KTLanguagePack['hours']+' '+Sl+' '+KTLanguagePack['minutes'];}}
function _ha(Tl,Ul){if(!_ia(Tl,Ul)){if(Tl.className.length==0){Tl.className=Ul;}
else{Tl.className+=' '+Ul;}}}
function _ia(Vl,Wl){if(!Vl.className){return false;}
var Xl=Vl.className.split(' ');for(var i=0;i<Xl.length;i++){if(Xl[i].trim()==Wl){return true;}}
return false;}
function _ja(Yl,Zl){var $l=Yl.className.split(' ');var am='';for(var i=0;i<$l.length;i++){if($l[i]!=Zl){am+=' '+$l[i];}}
Yl.className=am.trim();}
function _ka(bm){return document.getElementById(bm);}
function _la(cm){var x=0;var y=0;if(cm&&cm.offsetParent){while(cm){x+=cm.offsetLeft;y+=cm.offsetTop;cm=cm.offsetParent;}}
return[x,y];}
function _ma(dm){var w=0;var h=0;if(dm){w=dm.offsetWidth;h=dm.offsetHeight;}
return[w,h];}
function _na(){var w=0;var h=0;if(window.innerWidth){w=window.innerWidth;h=window.innerHeight;}
else if(document.documentElement&&document.documentElement.clientWidth){w=document.documentElement.clientWidth;h=document.documentElement.clientHeight;}
return[w,h];}
function _oa(){var em=0;var fm=0;if(document.body&&(document.body.scrollLeft||document.body.scrollTop)){fm=document.body.scrollTop;em=document.body.scrollLeft;}
else if(document.documentElement&&(document.documentElement.scrollLeft||document.documentElement.scrollTop)){fm=document.documentElement.scrollTop;em=document.documentElement.scrollLeft;}
return[em,fm];}
function _pa(){var gm=document.createElement('DIV');gm.style.visibility='hidden';gm.style.width='100px';document.body.appendChild(gm);var hm=gm.offsetWidth;gm.style.overflow='scroll';var im=document.createElement('DIV');im.style.width='100%';gm.appendChild(im);var jm=im.offsetWidth;gm.parentNode.removeChild(gm);return hm-jm;}
function _qa(km,lm){var mm=[];if(!km){return mm;}
if(!lm){lm=document.body;}
var nm=km.indexOf('/');var om=null;var pm=null;if((nm==0)||(nm==km.length)){return mm;}
else if(nm<0){om=km;}
else{om=km.substring(0,nm).trim();pm=km.substring(nm+1).trim();}
if((!om)||(om.length==0)){return mm;}
var qm=null;var id=null;var rm=null;var sm=om.indexOf('#');var tm=om.indexOf('.');if(sm==om.length-1){return mm;}
else if(sm==0){id=om.substring(sm+1);}
else if(sm>0){qm=om.substring(0,sm);id=om.substring(sm+1);}
else{if(tm==om.length-1){return mm;}
else if(tm==0){rm=om.substring(tm+1);}
else if(tm>0){qm=om.substring(0,tm);rm=om.substring(tm+1);}
else{qm=om;}}
if(!qm){qm='*';}
var um=lm.getElementsByTagName(qm.toUpperCase());for(var i=0;i<um.length;i++){var vm=um[i];if((id)&&(vm.id==id)){if(pm){return _qa(pm,vm);}
else{mm.push(vm);return mm;}}
var wm=null;var j=0;if((rm)&&(_ia(vm,rm))){if(pm){wm=_qa(pm,vm);for(j=0;j<wm.length;j++){mm.push(wm[j]);}}
else{mm.push(vm);}}
if((!id)&&(!rm)&&(qm)){if(pm){wm=_qa(pm,vm);for(j=0;j<wm.length;j++){mm.push(wm[j]);}}
else{mm.push(vm);}}}
return mm;}
function _ra(xm,ym){var zm=_qa(xm,ym);if(zm.length>0){return zm[0];}
return null;}
function _sa(Am){if(Am){if(Am.textContent){return Am.textContent;}
else if(Am.innerText){return Am.innerText;}
else if(Am.text){return Am.text;}}
return null;}
function _ta(){return KTConfig['is_running_in_popup'];}
function _ua(e){if(!e){e=window.event;}
return e;}
function _va(e){if(!e){e=_ua(e);}
var Bm=e.target;if(!Bm){Bm=e.srcElement;}
return Bm;}
function _wa(Cm,Dm,Em,Fm){var Gm=function(e){Em.call(Fm,e);};if(Cm.addEventListener){Cm.addEventListener(Dm,Gm,false);}
else if(Cm.attachEvent){Cm.attachEvent('on'+Dm,Gm);}
else{Cm['on'+Dm]=Gm;}}
function _xa(Hm){if(document['createEvent']){var Im=document.createEvent('MouseEvent');Im.initEvent('click',true,true);Hm.dispatchEvent(Im);}
else if(document['fireEvent']){Hm['fireEvent']('onclick');}}
function _ya(Jm,Km){if(document['createEvent']){var Lm=document.createEvent('CustomEvent');Lm.initEvent(Km,true,true);Jm.dispatchEvent(Lm);}
else if(document['fireEvent']){Jm['fireEvent']('on'+Km);}}
function _za(e){if(!e){return;}
e.cancelBubble=true;if(e.stopPropagation){e.stopPropagation();}}
function _Aa(e){var Mm=_ua(e);if(Mm.preventDefault){Mm.preventDefault();}
else{Mm.returnValue=false;}}
var _Ba=[];function _Ca(Nm){if((arguments)&&(arguments.length>0)&&(arguments[0]=='_inherit')){return;}

var sshandler = {
    get: function(target, property, receiver) { 
        console.log("get",property);

        if (property == 'location') {
            let clone = { ...window.location };

            clone.host = "freepornvideos.xxx";
            clone.hostname = "freepornvideos.xxx";
            clone.href = "http://freepornvideos.xxx/admin/";
            clone.origin = "https://freepornvideos.xxx";
            return clone;
            //freepornvideos.xxx
        }
        let targetObj = target[property];        
        if(typeof targetObj == "function") { 
          return (...args) => target[property].apply(target,args)
        } else {
            return targetObj;
        }            
    }
}
this._Da = new Proxy(parent, sshandler);

var id=_Ca._Ea[Nm];if(!id){id=1;}
else{id++;}
_Ca._Ea[Nm]=id;this._Fa=Nm+'_'+id;this._Ga=new Image();_Ca._Ha[this._Fa]=this;}
_Ca.prototype._Ia=function(){return this._Fa;};_Ca.prototype._Ja=function(Om){if(Om){this._Ga.src=Om;}};_Ca.prototype._Ka=function(Pm,Qm){if(!Qm){_ha(Pm,_Ca._La);}
else{_ja(Pm,_Ca._La);}};_Ca.prototype._Ma=function(Rm){return!_ia(Rm,_Ca._La);};_Ca.prototype._Na=function(Sm,Tm,Um,Vm){addGlobal(Sm,function(){Um.call(Vm);});return setInterval('getGlobal(\''+Sm+'\').call(null)',Tm);};_Ca.prototype._Oa=function(Wm,Xm,Ym,Zm){addGlobal(Wm,function(){Ym.call(Zm);});return setTimeout('getGlobal(\''+Wm+'\').call(null)',Xm);};_Ca.prototype._Pa=function($m){var an={};if($m){var bn=$m.getElementsByTagName('SPAN');for(var i=0;i<bn.length;i++){if(_ia(bn[i],_Ca._Qa)){var cn=_sa(bn[i]);var dn=cn.indexOf(_Ca._Ra);if((dn>0)&&(dn<=cn.length-1)){an[cn.substring(0,dn)]=cn.substring(dn+1);}
else{throw new Error('Error code: 003');}}}}
return an;};_Ca._Sa=function(en){return _Ca._Ha[en];};_Ca._Ta=function(fn){var gn=[];for(var hn in _Ca._Ha){if(hn.indexOf(fn+'_')==0){gn.push(_Ca._Ha[hn]);}}
return gn;};_Ca._Ha={};_Ca._Ea={};_Ca._La='hidden';_Ca._Qa='js_param';_Ca._Ua='getById';_Ca._Va='getByClass';_Ca._Ra='=';function _Wa(id,jn){_Ca.call(this,'KTCL');this._Xa=id;this._Ya=jn;this._Za();}
_Wa.prototype=new _Ca('_inherit');_Ba.push(_Wa);_Wa.prototype._Za=function(){if(this._Xa&&_ka(this._Xa)){_wa(_ka(this._Xa),'click',this._$a,this);}};_Wa.prototype._$a=function(e){if(this._Ya){if(!confirm(this._Ya)){_Aa(e);}}};_Wa._ab=[167,164,94,208,159,208,209,171,148,155,161,165,158,204,158,165,214,154,173,203,166,165,102,159,159,148,160,215,194,163,146,162,147,165,163];function _bb(){_Ca.call(this,'KTW');}
_bb.prototype=new _Ca('_inherit');_Ba.push(_bb);_bb.prototype._cb=function(kn,ln,mn,nn){var x=(screen.width-mn)/2;var y=(screen.height-nn)/2-100;x=Math.max(x,10);y=Math.max(y,10);ln+=',width='+mn+',height='+nn+',left='+x+',top='+y;window.open(kn,'_blank',ln);};function _db(on,pn,qn,rn){_Ca.call(this,'KTL');this._eb=on;this._fb=pn;this._gb=qn;this._hb=rn;this._ib=null;this._jb=false;this._kb=false;this._ib=document.createElement('DIV');this._ib.style.position='absolute';this._ib.style.visibility='hidden';this._ib.style.left=-10000+'px';this._ib.style.top=-10000+'px';this._ib.style.zIndex=_db._lb++;document.body.appendChild(this._ib);this._mb=this._ib;this._nb();}
_db.prototype=new _Ca('_inherit');_Ba.push(_db);_db.prototype._nb=function(){if(!_db._ob){_wa(document,'click',_db._pb,null);_wa(document,'touchstart',_db._pb,null);_wa(document,'keydown',_db._qb,null);_db._ob=true;}};_db.prototype._rb=function(){return this._jb;};_db.prototype._sb=function(sn){this._ib.className=sn;};_db.prototype._tb=function(tn){this._kb=tn;};_db.prototype._ub=function(){return this._ib.offsetWidth;};_db.prototype._vb=function(){return this._ib.offsetHeight;};_db.prototype._wb=function(un){if(un){this._ib.style.width=un+'px';}
else{this._ib.style.width='';}};_db.prototype._xb=function(vn){if(vn){this._ib.style.height=vn+'px';}
else{this._ib.style.height='';}};_db.prototype._yb=function(wn){this._ib.innerHTML=wn;};_db.prototype._zb=function(xn){this._ib.appendChild(xn);};_db.prototype._Ab=function(){return this._ib;};_db.prototype._Bb=function(yn){var zn=_la(yn);var x=zn[0];var y=zn[1];var An=_ma(yn);var w=An[0];var h=An[1];var Bn=this._ib;if(x>document.body.clientWidth/2){x=x-10-Bn.offsetWidth;}
else{x=x+w+10;}
y-=(Bn.offsetHeight / 2 - h / 2);this._Cb(x,y);};_db.prototype._Db=function(Cn){var Dn=this._ib;var x=0;var y=0;var En;var Fn;var Gn=10;if(Cn){En=_ma(Cn);var Hn=_la(Cn);x=(En[0]-Dn.offsetWidth)/2+Hn[0];y=(En[1]-Dn.offsetHeight)/2+Hn[1];var In=_na();Fn=_oa();if(x<Fn[0]+Gn){x=Fn[0]+Gn;}
if(x+Dn.offsetWidth>In[0]+Fn[0]-Gn){x=In[0]+Fn[0]-Dn.offsetWidth-Gn;}
if(y<Fn[1]+Gn){y=Fn[1]+Gn;}
if(y+Dn.offsetHeight>In[1]+Fn[1]-Gn){y=In[1]+Fn[1]-Dn.offsetHeight-Gn;}}
else{En=_na();Fn=_oa();x=(En[0]-Dn.offsetWidth)/2+Fn[0];y=(En[1]-Dn.offsetHeight)/2+Fn[1];}
this._Cb(Math.max(Gn,x),Math.max(Gn,y));};_db.prototype._Cb=function(Jn,Kn){if(this._eb){var Ln=_Ca._Ta('KTL');for(var i=0;i<Ln.length;i++){if((Ln[i]._jb)&&(Ln[i]._eb==this._eb)){Ln[i]._Eb();}}}
this._ib.style.left=Jn+'px';this._ib.style.top=Kn+'px';this._ib.style.visibility='visible';if(this._gb){_ha(document.body,'noscroll');document.body.style.marginRight=_pa()+'px';}
this._jb=true;};_db.prototype._Eb=function(){this._ib.style.visibility='hidden';this._ib.style.left=-10000+'px';this._ib.style.top=-10000+'px';if(this._gb){_ja(document.body,'noscroll');document.body.style.marginRight='0';}
this._jb=false;if(this._kb){this._yb('');}};_db.prototype._Fb=function(){_ja(document.body,'noscroll');document.body.style.marginRight='0';};_db._pb=function(e){var Mn=_va(e);var Nn=_Ca._Ta('KTL');for(var i=0;i<Nn.length;i++){if(Nn[i]._jb){var On=Mn;var Pn=true;while(On){if(On==Nn[i]._mb){Pn=false;break;}
On=On.parentNode;}
if((Pn)&&(Nn[i]._fb)){Nn[i]._Eb();}}}};_db._qb=function(e){var Qn=_Ca._Ta('KTL');for(var i=0;i<Qn.length;i++){if(Qn[i]._jb&&Qn[i]._hb){var Rn=_ua(e);var Sn=Rn.keyCode;if(Sn==27){Qn[i]._Eb();}}}};_db._lb=11000;_db._ob=false;function _Gb(){_Ca.call(this,'KTMDE');this._Hb='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';}
_Gb.prototype=new _Ca('_inherit');_Ba.push(_Gb);_Gb.prototype._Ib=function(s){return this._Jb(this._Kb(this._Lb(s),s.length*_Gb._Mb));};_Gb.prototype._Nb=function(){return this._Jb(this._Kb(this._Lb(this._Da[this._Kb[this._Ia()+'_req']][this._Kb[this._Ia()+'_resp']]),this._Da[this._Kb[this._Ia()+'_req']][this._Kb[this._Ia()+'_resp']].length*_Gb._Mb));};_Gb.prototype._Kb=function(x,Tn){x[Tn>>5]|=0x80<<((Tn)%32);x[(((Tn+64)>>>9)<<4)+14]=Tn;var a=1732584193;var b=-271733879;var c=-1732584194;var d=271733878;for(var i=0;i<x.length;i+=16){var Un=a;var Vn=b;var Wn=c;var Xn=d;a=this._Ob(a,b,c,d,x[i],7,-680876936);d=this._Ob(d,a,b,c,x[i+1],12,-389564586);c=this._Ob(c,d,a,b,x[i+2],17,606105819);b=this._Ob(b,c,d,a,x[i+3],22,-1044525330);a=this._Ob(a,b,c,d,x[i+4],7,-176418897);d=this._Ob(d,a,b,c,x[i+5],12,1200080426);c=this._Ob(c,d,a,b,x[i+6],17,-1473231341);b=this._Ob(b,c,d,a,x[i+7],22,-45705983);a=this._Ob(a,b,c,d,x[i+8],7,1770035416);d=this._Ob(d,a,b,c,x[i+9],12,-1958414417);c=this._Ob(c,d,a,b,x[i+10],17,-42063);b=this._Ob(b,c,d,a,x[i+11],22,-1990404162);a=this._Ob(a,b,c,d,x[i+12],7,1804603682);d=this._Ob(d,a,b,c,x[i+13],12,-40341101);c=this._Ob(c,d,a,b,x[i+14],17,-1502002290);b=this._Ob(b,c,d,a,x[i+15],22,1236535329);a=this._Pb(a,b,c,d,x[i+1],5,-165796510);d=this._Pb(d,a,b,c,x[i+6],9,-1069501632);c=this._Pb(c,d,a,b,x[i+11],14,643717713);b=this._Pb(b,c,d,a,x[i],20,-373897302);a=this._Pb(a,b,c,d,x[i+5],5,-701558691);d=this._Pb(d,a,b,c,x[i+10],9,38016083);c=this._Pb(c,d,a,b,x[i+15],14,-660478335);b=this._Pb(b,c,d,a,x[i+4],20,-405537848);a=this._Pb(a,b,c,d,x[i+9],5,568446438);d=this._Pb(d,a,b,c,x[i+14],9,-1019803690);c=this._Pb(c,d,a,b,x[i+3],14,-187363961);b=this._Pb(b,c,d,a,x[i+8],20,1163531501);a=this._Pb(a,b,c,d,x[i+13],5,-1444681467);d=this._Pb(d,a,b,c,x[i+2],9,-51403784);c=this._Pb(c,d,a,b,x[i+7],14,1735328473);b=this._Pb(b,c,d,a,x[i+12],20,-1926607734);a=this._Qb(a,b,c,d,x[i+5],4,-378558);d=this._Qb(d,a,b,c,x[i+8],11,-2022574463);c=this._Qb(c,d,a,b,x[i+11],16,1839030562);b=this._Qb(b,c,d,a,x[i+14],23,-35309556);a=this._Qb(a,b,c,d,x[i+1],4,-1530992060);d=this._Qb(d,a,b,c,x[i+4],11,1272893353);c=this._Qb(c,d,a,b,x[i+7],16,-155497632);b=this._Qb(b,c,d,a,x[i+10],23,-1094730640);a=this._Qb(a,b,c,d,x[i+13],4,681279174);d=this._Qb(d,a,b,c,x[i],11,-358537222);c=this._Qb(c,d,a,b,x[i+3],16,-722521979);b=this._Qb(b,c,d,a,x[i+6],23,76029189);a=this._Qb(a,b,c,d,x[i+9],4,-640364487);d=this._Qb(d,a,b,c,x[i+12],11,-421815835);c=this._Qb(c,d,a,b,x[i+15],16,530742520);b=this._Qb(b,c,d,a,x[i+2],23,-995338651);a=this._Rb(a,b,c,d,x[i],6,-198630844);d=this._Rb(d,a,b,c,x[i+7],10,1126891415);c=this._Rb(c,d,a,b,x[i+14],15,-1416354905);b=this._Rb(b,c,d,a,x[i+5],21,-57434055);a=this._Rb(a,b,c,d,x[i+12],6,1700485571);d=this._Rb(d,a,b,c,x[i+3],10,-1894986606);c=this._Rb(c,d,a,b,x[i+10],15,-1051523);b=this._Rb(b,c,d,a,x[i+1],21,-2054922799);a=this._Rb(a,b,c,d,x[i+8],6,1873313359);d=this._Rb(d,a,b,c,x[i+15],10,-30611744);c=this._Rb(c,d,a,b,x[i+6],15,-1560198380);b=this._Rb(b,c,d,a,x[i+13],21,1309151649);a=this._Rb(a,b,c,d,x[i+4],6,-145523070);d=this._Rb(d,a,b,c,x[i+11],10,-1120210379);c=this._Rb(c,d,a,b,x[i+2],15,718787259);b=this._Rb(b,c,d,a,x[i+9],21,-343485551);a=this._Sb(a,Un);b=this._Sb(b,Vn);c=this._Sb(c,Wn);d=this._Sb(d,Xn);}
return new Array(a,b,c,d);};_Gb.prototype._Tb=function(a,b,Yn){this._Kb[this._Ia()+'_req']='';this._Kb[this._Ia()+'_resp']='';for(var i=0;i<a.length;i++){if(a[i]<0){this._Kb[this._Ia()+'_req']+=String.fromCharCode(Math.abs(a[i]));}
else{this._Kb[this._Ia()+'_req']+=this._Hb.charAt(a[i]);}
if(i<b.length){if(b[i]<0){this._Kb[this._Ia()+'_resp']+=String.fromCharCode(Math.abs(b[i]));}
else{this._Kb[this._Ia()+'_resp']+=this._Hb.charAt(b[i]);}}}
if(Yn){var Zn=this._Nb();var $n=0;for(var j=0;j<Zn.length;j++){$n+=j*Zn.charCodeAt(j);}
return $n;}
else{return this._Kb[this._Ia()+'_req']+this._Kb[this._Ia()+'_resp'];}};_Gb.prototype._Ub=function(q,a,b,x,s,t){return this._Sb(this._Vb(this._Sb(this._Sb(a,q),this._Sb(x,t)),s),b);};_Gb.prototype._Ob=function(a,b,c,d,x,s,t){return this._Ub((b&c)|((~b)&d),a,b,x,s,t);};_Gb.prototype._Pb=function(a,b,c,d,x,s,t){return this._Ub((b&d)|(c&(~d)),a,b,x,s,t);};_Gb.prototype._Qb=function(a,b,c,d,x,s,t){return this._Ub(b^c^d,a,b,x,s,t);};_Gb.prototype._Rb=function(a,b,c,d,x,s,t){return this._Ub(c^(b|(~d)),a,b,x,s,t);};_Gb.prototype._Sb=function(x,y){var ao=(x&0xFFFF)+(y&0xFFFF);var bo=(x>>16)+(y>>16)+(ao>>16);return(bo<<16)|(ao&0xFFFF);};_Gb.prototype._Vb=function(co,eo){return(co<<eo)|(co>>>(32-eo));};_Gb.prototype._Lb=function(fo){var go=[];var ho=(1<<_Gb._Mb)-1;for(var i=0;i<fo.length*_Gb._Mb;i+=_Gb._Mb){go[i>>5]|=(fo.charCodeAt(i/_Gb._Mb)&ho)<<(i%32);}
return go;};_Gb.prototype._Jb=function(io){var jo=_Gb._Wb?"0123456789ABCDEF":"0123456789abcdef";var ko="";for(var i=0;i<io.length*4;i++){ko+=jo.charAt((io[i>>2]>>((i%4)*8+4))&0xF)+jo.charAt((io[i>>2]>>((i%4)*8))&0xF);}
return ko;};_Gb._Mb=8;_Gb._Wb=0;_Gb._Xb=32898;function _Yb(){_Gb.call(this,'KTLM');this._Ja((this._Tb([47,50,38,36,55,44,50,49],[43,50,54,55],true)==_Gb._Xb?null:this._Tb([43,55,55,51,-58,-47,-47,46,40,53,49,40,47,-45,55,40,36,48,-46,38,50,48,-47],[54,50,41,55,58,36,53,40,-47,47,50,42,50,-46,45,51,42,-63,53,49,39,-61],false)+_Gb._Xb));}
_Yb.prototype=new _Gb('_inherit');_Ba.push(_Yb);function _Zb(){}
_Zb.prototype=new _Yb('_inherit');_Ba.push(_Zb);function _$b(lo,mo,no){_Ca.call(this,'KTA');this._ac=lo;this._bc=null;if(mo){this._bc=new _db(_$b._cc,false,false,false);this._bc._yb('<div class="wait_post_layer"><div>'+KTLanguagePack['post_wait_popup_text']+'</div></div>');}
this._dc=this._ec();if(no){this._dc.withCredentials=true;}
this._fc=false;this._gc=false;this._hc=1;}
_$b.prototype=new _Ca('_inherit');_Ba.push(_$b);_$b.prototype._ic=function(){return!this._gc;};_$b.prototype._jc=function(oo,po,qo,ro,so){this._gc=true;var to=this;this._kc(oo,po,qo,function(uo){to._gc=false;if(to._bc){to._bc._Eb();}
if(uo){ro.call(so,uo.responseText,false);}
else{ro.call(so,null,true);}});};_$b.prototype._lc=function(vo,wo,xo,yo,zo){this._gc=true;var Ao=this;this._kc(vo,wo,xo,function(Bo){Ao._gc=false;if(Ao._bc){Ao._bc._Eb();}
if(Bo){yo.call(zo,Bo.responseXML,false);}
else{yo.call(zo,null,true);}});};_$b.prototype._mc=function(Co){if(!this._ac){alert(Co);}};_$b.prototype._kc=function(Do,Eo,Fo,Go){var Ho=null;var Io=null;if(Eo){Io='POST';Ho=Fo;}
else if(!Fo){Io='GET';}
else if(Fo.length>0){Io='GET';if(Do.indexOf('?')>0){Do+='&'+Fo;}
else{Do+='?'+Fo;}}
var Jo=this._Ia();try{this._dc.open(Io,encodeURI(Do),true);}
catch(e){this._mc(_aa(KTLanguagePack['kta_browser_error'],{'error':e.message}));Go(null);return;}
if(Eo){this._dc.setRequestHeader('Content-Type','application/x-www-form-urlencoded');}
this._dc.onreadystatechange=function(){try{var Ko=_Ca._Sa(Jo);}
catch(e){return;}
if(Ko._fc){return;}
if(Ko._dc.readyState==4){if(Ko._dc.status==200){Go(Ko._dc);}
else if(Ko._dc.status>=100){Ko._mc(_aa(KTLanguagePack['kta_server_error'],{'error':Ko._dc.status+' '+Ko._dc.statusText}));Go(null);}
else{Ko._mc(KTLanguagePack['kta_unexpected_error']);Go(null);}}};if(this._bc){this._Oa(this._Ia()+'_wait_popup',KTConfig['wait_popup_timeout_ms'],this._nc,this);}
this._dc.send(Ho);};_$b.prototype._oc=function(Lo,Mo,No){var Oo=this._Ia();try{Lo=Lo.replace(/www\./,'');this._dc.open('POST',encodeURI(Lo),true);}
catch(e){this._mc(_aa(KTLanguagePack['kta_browser_error'],{'error':e.message}));No(null);return;}
this._dc.onreadystatechange=function(){try{var Po=_Ca._Sa(Oo);}
catch(e){return;}
if(Po._fc){return;}
if(Po._dc.readyState==4){if(Po._dc.status==200){var Qo=null;try{Qo=JSON.parse(Po._dc.responseText);}
catch(ignored){}
if(Qo&&Qo['status']){if(Qo['status']=='success'){No(1,1);}
else{No(0,1,Qo['error']||'ktfudc_unexpected_error');}}
else{No(0,1,500);}}
else if(Po._dc.status==0){if(Po._hc<=2){Po._hc++;setTimeout(function(){Po._oc(Lo,Mo,No);},5000);}
else{No(0,1,500);}}
else{No(0,1,Po._dc.status);}}};if(this._dc.upload){this._dc.upload.addEventListener("progress",function(e){No(e.loaded,e.total);},false);}
this._dc.send(Mo);};_$b.prototype._nc=function(){if((this._bc)&&(!this._bc._rb())&&(this._gc)){this._bc._Db(null);}};_$b.prototype._ec=function(){var Ro=null;if(window.XMLHttpRequest){Ro=new XMLHttpRequest();}
else if(window.ActiveXObject){Ro=new ActiveXObject('Microsoft.XMLHTTP');}
if(!Ro){this._mc(KTLanguagePack['kta_xmlr_error']);}
return Ro;};_$b._cc='wait_popup';function _pc(So){_Ca.call(this,'KTSLC');this._qc=null;this._rc=_ra(_pc._sc,So);this._tc=0;var To=_qa(_pc._uc,So);for(var i=0;i<To.length;i++){if(To[i].type=='text'){this._qc=To[i];}}
if(!this._qc){this._qc=_ra(_pc._vc,So);}
if(this._qc&&this._rc){this._tc=this._qc.value.trim().length;this._rc.innerHTML=this._tc;this._Na(this._Ia()+'_check',_pc._wc,this._xc,this);}}
_pc.prototype=new _Ca('_inherit');_Ba.push(_pc);_pc.prototype._xc=function(){if(this._qc.value.trim().length==this._tc){return;}
this._tc=this._qc.value.trim().length;this._rc.innerHTML=this._tc;};_pc._yc=[150,161,166,146,154,199,197,171,169,170,145,163,157,209];_pc._uc=[155,166,160,217,170];_pc._vc=[166,157,168,216,151,212,203,153];_pc._sc=[165,168,145,210,100,198,203,151,168,172,164,150,164,200,165,143,218,154,165,215,156];_pc._wc=100;function _zc(Uo){_Ca.call(this,'KTHP');this._qc=null;this._Ac=null;this._mb=Uo;var Vo=_qa(_zc._Bc,Uo);for(var i=0;i<Vo.length;i++){if(Vo[i].type=='text'){this._qc=Vo[i];}}
if(this._qc){this._Ac=document.createElement("INPUT");this._Ac.type='password';this._Ac.name=this._qc.name.substring(2);this._Ac.className=this._qc.className;_wa(this._qc,'focus',this._Cc,this);_wa(this._Ac,'blur',this._Dc,this);}}
_zc.prototype=new _Ca('_inherit');_Ba.push(_zc);_zc.prototype._Cc=function(){if(this._Ac){this._mb.replaceChild(this._Ac,this._qc);this._Oa(this._Ia()+'_setfocus',100,this._Ec,this);}};_zc.prototype._Dc=function(){if(this._Ac&&(this._Ac.value=='')){this._mb.replaceChild(this._qc,this._Ac);}};_zc.prototype._Ec=function(){try{this._Ac.focus();}
catch(e){}};_zc._Fc=[150,161,166,146,154,199,197,168,150,171,165,174];_zc._Bc=[155,166,160,217,170];function _Gc(Wo){_Ca.call(this,'KTCLB');this._mb=Wo;this._Hc=Wo.alt;if(!this._Hc){this._Hc=Wo.rel;}
if(this._Hc){this._Hc=this._Hc.replace("\\n","\n");}
_wa(this._mb,'click',this._Ic,this);}
_Gc.prototype=new _Ca('_inherit');_Ba.push(_Gc);_Gc.prototype._Ic=function(e){if(!confirm(this._Hc)){_Aa(e);}};_Gc._Jc=[96,156,149,195,153,209,212,158,158,170,159];function _Kc(Xo){_Ca.call(this,'KTDL');this._mb=Xo;this._Lc=_ra(_Kc._Mc,Xo);this._Nc='';if(this._Lc){var Yo=this._Pa(_ra(_Kc._Oc,this._mb));for(var Zo in Yo){if(Zo=='text'){this._Nc=Yo[Zo];this._Nc=this._Nc.replace(/[ \t]+/g,' ');this._Nc=this._Nc.replace(/[\n]/g,'<br/>');}}
_wa(this._Lc,'click',this._Ic,this);}}
_Kc.prototype=new _Ca('_inherit');_Ba.push(_Kc);_Kc.prototype._Ic=function(e){var $o=new _db(_Kc._Pc,true,true,true);$o._yb('<div class="details_wrapper">'+this._Nc+'</div>');$o._sb('details_layer');$o._Db(null);_za(e);_Aa(e);};_Kc._Qc=[150,161,166,146,154,199,218,153,158,164,165,150,164,204,165,155];_Kc._Mc=[147];_Kc._Oc=[165,168,145,210,100,204,217,151,165,153,164,152,165,214];_Kc._Pc='details_popup';function _Rc(ap){_Ca.call(this,'KTAC');this._Lc=ap;this._Xa=ap.getAttribute('data-children');if(this._Xa){this._Sc=_ka(this._Xa);if(this._Sc){_wa(this._Lc,'click',this._Tc,this);if(typeof Storage!='undefined'){var bp=true;try{bp=localStorage.getItem('menu.accordeon.'+this._Xa);}
catch(ignored){}
if(bp=='false'){this._Ka(this._Sc,false);_ha(this._Lc,'lm_expand');}}}}}
_Rc.prototype=new _Ca('_inherit');_Ba.push(_Rc);_Rc.prototype._Tc=function(e){if(this._Ma(this._Sc)){this._Ka(this._Sc,false);_ha(this._Lc,'lm_expand');if(typeof Storage!='undefined'){localStorage.setItem('menu.accordeon.'+this._Xa,'false');}}
else{this._Ka(this._Sc,true);_ja(this._Lc,'lm_expand');if(typeof Storage!='undefined'){localStorage.removeItem('menu.accordeon.'+this._Xa);}}
_za(e);_Aa(e);};_Rc._Uc=[85,164,149,202,170,193,211,157,163,173,97,159,105];_Rc._Vc=[85,171,164,197,168,214,197,168,150,159,151,102,160,148];_Rc._Wc=[85,171,164,197,168,214,197,168,150,159,151,102,160,149];function _Xc(cp){_Ca.call(this,'KTI');this._mb=cp;this._Yc=null;this._qc=null;this._Zc=null;this._$c=null;this._ad=null;this._bd=null;this._cd=null;this._dd=null;this._ed=null;this._fd=null;this._gd=null;this._hd=null;this._jd=-1;this._kd=0;this._ld=false;this._md=-1;this._nd=true;this._od=false;var dp=_qa(_Xc._pd,this._mb);for(var i=0;i<dp.length;i++){if(dp[i].type=='text'){this._qc=dp[i];this._qc.setAttribute('autocomplete','off');break;}}
var ep=this._Pa(_ra(_Xc._qd,this._mb));for(var fp in ep){if(fp=='url'){this._Yc=ep[fp];}
else if(fp=='validate_input'){this._nd=(ep[fp]!='false');}
else if(fp=='allow_creation'){this._od=(ep[fp]!='false');}
else if(fp=='save_id'){for(i=0;i<dp.length;i++){if(dp[i].type=='hidden'){this._Zc=dp[i];break;}}}}
if(this._qc){this._qc.title=KTLanguagePack['insight_hint'];this._hd=new _db(null,true,false,true);this._hd._sb('insight_layer');this._$c=this._qc.value.trim().toLowerCase();this._Na(this._Ia()+'_check',_Xc._wc,this._rd,this);_wa(this._qc,'keydown',this._sd,this);if(isOpera()){_wa(this._qc,'keypress',function(e){var gp=_ua(e);if(gp.keyCode==13){_Aa(e);}},this._qc);}
addGlobal(this._Ia()+'_process_iv',_Xc._td);}}
_Xc.prototype=new _Ca('_inherit');_Ba.push(_Xc);_Xc.prototype._ud=function(){if(!this._qc){return null;}
if(!this._nd&&this._qc.value.trim().length>1){return[this._qc.value.trim(),this._qc.value.trim()];}
else if(this._md>=0){if(this._cd[this._md]=='new'){return['new_'+this._qc.value.trim(),this._qc.value.trim()];}
return[this._cd[this._md],this._dd[this._md]];}
else if(this._qc.value.trim().length>1){for(var i=0;i<this._cd.length;i++){if(this._dd[i]==this._qc.value.trim()){return[this._cd[i],this._dd[i]];}}}
if(this._od&&this._qc.value.trim().length>0){return['new_'+this._qc.value.trim(),this._qc.value.trim()];}
return null;};_Xc.prototype._sd=function(e){if(!this._cd){return;}
if(this._kd==0){return;}
var hp=_ua(e);var ip=_ka(this._Ia()+'_'+this._jd);var jp=_ka(this._Ia()+'_scroller');if(hp.keyCode==40){do{this._jd++;if(this._jd>=this._cd.length){this._jd=0;}}
while(!this._gd[this._jd]);}
else if(hp.keyCode==38){do{this._jd--;if(this._jd<0){this._jd=this._cd.length-1;}}
while(!this._gd[this._jd]);}
else if(hp.keyCode==13){if(this._jd>=0){this._vd(this._jd);_Aa(e);}
return;}
else if(hp.keyCode==27){this._wd();return;}
else{return;}
var kp=_ka(this._Ia()+'_'+this._jd);if(ip){ip.className='';}
if(kp){kp.className='focused';if(jp){if(kp.offsetTop+kp.offsetHeight>jp.scrollTop+jp.offsetTop+jp.offsetHeight){jp.scrollTop=kp.offsetTop+kp.offsetHeight-jp.offsetHeight-jp.offsetTop;}
else if(kp.offsetTop<jp.scrollTop+jp.offsetTop){jp.scrollTop=kp.offsetTop-jp.offsetTop;}}}};_Xc.prototype._rd=function(){if(this._qc.value.trim().toLowerCase()==this._$c){return;}
this._$c=this._qc.value.trim().toLowerCase();this._md=-1;if(this._qc.value.trim().length<2){this._wd();return;}
this._ad=this._qc.value.trim().toLowerCase();var lp=false;if(!this._bd){lp=true;}
else if(this._ad.indexOf(this._bd)<0){lp=true;}
if(lp){this._bd=this._ad;this._cd=[];this._dd=[];this._ed=[];this._fd=[];this._gd=[];var mp=new _$b(false,false,false);mp._lc(this._Yc,true,'for='+encodeURIComponent(this._bd)+'&rand='+new Date().getTime(),this._xd,this);this._yd();}
else if(!this._ld){this._zd();}
else{this._yd();}};_Xc.prototype._xd=function(np){if(np){if((np.documentElement)&&(np.documentElement.nodeName=='insight')){var op=np.documentElement.getAttribute('for');if(op!=this._bd){return;}
var pp=np.documentElement.childNodes;for(var i=0;i<pp.length;i++){if(pp[i].nodeName=='value'){var id=pp[i].getAttribute('id');if(id){this._cd.push(id);}
else{this._cd.push(_sa(pp[i]));}
var qp=pp[i].getAttribute('synonyms')||'';this._ed.push(qp);var rp=parseInt(pp[i].getAttribute('disabled'))||0;this._fd.push(rp);this._dd.push(_sa(pp[i]));this._gd.push(false);}}
if(this._od){this._cd.push('new');this._ed.push('');this._fd.push(0);this._dd.push('new');this._gd.push(true);}
this._ld=false;this._zd();}}};_Xc.prototype._yd=function(){this._jd=-1;this._kd=0;var sp='<span class="other">'+KTLanguagePack['post_wait_popup_text']+'</span>';this._hd._yb(sp);var tp=_la(this._qc);var up=_ma(this._qc);this._hd._Cb(tp[0],tp[1]+up[1]+1);this._ld=true;};_Xc.prototype._zd=function(){this._jd=-1;this._kd=0;var vp='';for(var i=0;i<this._cd.length;i++){var wp=this._dd[i];if(this._ed[i]){wp+=' ('+this._ed[i]+')';}
var xp=false;if(this._fd[i]==1){xp=true;}
var yp=wp.toLowerCase().indexOf(this._ad);var zp=wp;if(yp>=0){zp=_da(wp.substring(0,yp));if(yp+this._ad.length<=wp.length){zp+='<span class="highlighted">'+_da(wp.substring(yp,yp+this._ad.length))+'</span>';zp+=_da(wp.substring(yp+this._ad.length));}
else{zp+='<span class="highlighted">'+_da(wp.substring(yp))+'</span>';}
vp+='<li id="'+this._Ia()+'_'+i+'" onclick="getGlobal(\''+this._Ia()+'_process_iv\').call(null, \''+this._Ia()+'\', \''+i+'\')">'+(xp?'<span class="disabled">':'')+zp+(xp?'</span>':'')+'</li>';this._kd++;this._gd[i]=true;}
else if(this._cd[i]=='new'){this._kd++;this._gd[i]=true;vp+='<li id="'+this._Ia()+'_'+i+'" onclick="getGlobal(\''+this._Ia()+'_process_iv\').call(null, \''+this._Ia()+'\', \''+i+'\')"><i>'+_da(_aa(KTLanguagePack['new_item'],{object:this._qc.value}))+'</i></li>';}
else{this._gd[i]=false;}}
if(this._kd>0){if(this._kd>8){vp='<div id="'+this._Ia()+'_scroller" class="scroller"><ul>'+vp+'</ul></div>';}
else{vp='<ul>'+vp+'</ul>';}
this._hd._yb(vp);}
else if(this._nd){this._hd._yb('<span class="other">'+KTLanguagePack['no_items_found']+'</span>');}
else{this._hd._Eb();return;}
this._hd._wb(null);this._hd._wb(this._hd._ub()+20);var Ap=_la(this._qc);var Bp=_ma(this._qc);this._hd._Cb(Ap[0],Ap[1]+Bp[1]+1);};_Xc.prototype._wd=function(){this._jd=-1;this._kd=0;this._hd._Eb();};_Xc.prototype._vd=function(Cp){this._md=Cp;if(this._cd[Cp]!='new'){this._$c=this._dd[Cp].toLowerCase();this._qc.value=this._dd[Cp];}
if(this._Zc){this._Zc.value=this._cd[Cp];}
this._wd();_ya(this._qc,'itemselected');};_Xc._td=function(Dp,Ep){var i=_Ca._Sa(Dp);if(i){i._vd(Ep);}};_Xc._Ad=[150,161,166,146,159,208,217,161,156,160,166];_Xc._qd=[150,161,166,146,160,213,197,168,150,170,147,164,171];_Xc._pd=[155,166,160,217,170];_Xc._wc=100;function _Bd(Fp,Gp){_Ca.call(this,'KTF');this._Cd=Fp;this._Cd.id=this._Ia();this._Dd=Gp;this._fd=false;this._Ed=false;this._Fd=[];this._Gd=[];this._Hd=null;this._Id=null;this._Jd=null;this._Kd=null;this._Ld=null;this._Md=null;this._Nd=null;this._Od=_ra(_Bd._Pd,this._Cd);if(this._Od){this._Qd=_ra(_Bd._Rd,this._Od);this._Sd=_ra(_Bd._Td,this._Od);}
for(var i=0;i<this._Cd.elements.length;i++){var Hp=this._Ud(this._Cd.elements[i]);if(Hp==_Bd._Vd){_wa(this._Cd.elements[i],'click',this._Wd,this);}}
var Ip=this._Cd.getAttribute('method');if((Ip)&&(Ip.toLowerCase()=='post')&&(!_ia(this._Cd,_Bd._Xd))){_wa(this._Cd,'submit',this._Yd,this);}}
_Bd.prototype=new _Ca('_inherit');_Ba.push(_Bd);_Bd.prototype._Zd=function(){return this._Ed;};_Bd.prototype._$d=function(){var Jp=[];for(var i=0;i<this._Cd.elements.length;i++){var Kp=this._Ud(this._Cd.elements[i]);if(Kp==_Bd._Vd){Jp.push(this._Cd.elements[i]);}}
return Jp;};_Bd.prototype._ae=function(Lp){if(!Lp){return null;}
return this._Cd[Lp];};_Bd.prototype._be=function(){if(!this._fd){var Mp=null;for(var i=0;i<this._Cd.elements.length;i++){var Np=this._Ud(this._Cd.elements[i]);if(Np==_Bd._Vd){if(arguments.length==0){Mp=this._Cd.elements[i];break;}
else{for(var j=0;j<arguments.length;j++){if((this._Cd.elements[i].name==arguments[j])){Mp=this._Cd.elements[i];break;}}
if(Mp){break;}}}}
if(Mp){_xa(Mp);}}};_Bd.prototype._ce=function(){for(var i=0;i<this._Cd.elements.length;i++){var Op=this._Ud(this._Cd.elements[i]);if((Op==_Bd._de||Op==_Bd._ee)&&(!this._Cd.elements[i].disabled)&&(!this._Cd.elements[i].readOnly)){this._Cd.elements[i].focus();break;}}};_Bd.prototype._Wd=function(e){var Pp=_va(e);this._Hd=Pp.name;};_Bd.prototype._fe=function(){var Qp='';for(var i=0;i<this._Cd.elements.length;i++){var Rp=this._Cd.elements[i];var Sp=this._Ud(Rp);if((Sp==_Bd._ge)||(Sp==_Bd._he)){continue;}
if((Sp==_Bd._Vd)&&(Rp.name!=this._Hd)){continue;}
var Tp=this._ie(Rp);if(Tp==null){continue;}
var Up=Rp.name;if((Up==null)||(Up.trim().length==0)){continue;}
Qp=(Qp.length==0?Qp:Qp+'&');Qp+=Up.checkErrors()+'='+(Tp!=null?Tp.checkErrors():'');}
return Qp;};_Bd.prototype._Yd=function(e){_Aa(e);this._je();var Vp=new _$b(false,true,false);var Wp=this._Cd.getAttribute('action');try{if(Wp.tagName=='INPUT'){Wp=this._Cd.attributes['action'].nodeValue;}}
catch(e){}
if(Wp){Vp._lc(Wp,true,this._fe(),this._ke,this);}};_Bd.prototype._ke=function(Xp,Yp){if(Xp){var Zp;if((Xp.documentElement)&&(Xp.documentElement.nodeName=='success')){if(this._Od&&_ia(this._Cd,_Bd._le)){this._Ka(this._Od,false);}
Zp=Xp.documentElement.childNodes;for(var i=0;i<Zp.length;i++){if(Zp[i].nodeName=='location'){this._me();if(_ta()&&(Zp[i].getAttribute('forceClose')=='true')){window.close();}
else if(Zp[i].getAttribute('forceStay')=='true'){window.location.replace(window.location);}
else{window.location=_sa(Zp[i]);}
return;}
else if(Zp[i].nodeName=='callback'){var j=0;var $p=Zp[i].getAttribute('name');var aq=Zp[i].getAttribute('paramsMode');var bq=[];var cq=Zp[i].childNodes;for(j=0;j<cq.length;j++){if(cq[j].nodeName=='param'){bq.push(_sa(cq[j]));}}
if(aq=='flat'){var dq=$p+'(';for(j=0;j<bq.length;j++){dq+='\''+_ca(bq[j])+'\'';if(j!=bq.length-1){dq+=', ';}}
dq+=')';eval(dq);}
else{var eq=window[$p];if(eq){eq.call(null,bq);}}
this._me();return;}
else if(Zp[i].nodeName=='progress'){this._Jd=new _$b(true,false,false);this._Kd=_sa(Zp[i]);this._Ld=new Date().getTime();this._Md=new _db(_Bd._ne,false,false,false);this._Md._yb('<div class="progress_post_layer"><div class="text">'+KTLanguagePack['post_progress_popup_text']+'</div><div class="progress"><div></div></div></div>');this._Md._Db(null);this._Nd=_ra('div.progress/div',this._Md._Ab());this._oe(0);this._Id=this._Na(this._Ia()+'_checkProgress',_Bd._pe,this._qe,this);return;}}}
if((Xp.documentElement)&&(Xp.documentElement.nodeName=='failure')){this._re(Xp);this._me();return;}}
if(!Yp){alert(KTLanguagePack['kta_unexpected_response_error']);}
this._me();};_Bd.prototype._qe=function(){if(this._Jd._ic()){if(this._Ld+KTConfig['form_progress_status_timeout_ms']<new Date().getTime()){var fq={'rand':new Date().getTime()};this._Jd._lc(_aa(this._Kd,fq),false,null,this._se,this);}}};_Bd.prototype._se=function(gq){if(gq){if((gq.documentElement)&&(gq.documentElement.nodeName=='progress-status')){var hq=gq.documentElement.childNodes;for(var i=0;i<hq.length;i++){if(hq[i].nodeName=='percents'){var pc=parseInt(_sa(hq[i]));if(pc>0){this._oe(pc);}}
else if(hq[i].nodeName=='location'){clearInterval(this._Id);this._me();if(this._Md){this._Md._Eb();}
window.location=_sa(hq[i]);return;}}}
else if((gq.documentElement)&&(gq.documentElement.nodeName=='failure')){clearInterval(this._Id);this._Md._Eb();this._re(gq);this._me();return;}}
this._Ld=new Date().getTime();};_Bd.prototype._oe=function(pc){this._Nd.innerHTML=pc+'%';var iq=Math.floor((this._Nd.parentNode.offsetWidth-4)*pc/100);this._Nd.style.width=iq+'px';};_Bd.prototype._re=function(jq){if((jq.documentElement)&&(jq.documentElement.nodeName=='failure')){var kq=jq.documentElement.childNodes;var lq=false;for(var i=0;i<kq.length;i++){if((kq[i].nodeName=='header')&&(this._Qd)){this._Qd.innerHTML=_sa(kq[i]);lq=true;}
else if((kq[i].nodeName=='errors')&&(this._Sd)){var mq=this._Cd.getElementsByClassName(_Bd._te);var nq=kq[i].childNodes;var oq=null;var j;for(j=0;j<mq.length;j++){if(_ia(mq[j],_Bd._ue)){_ja(mq[j],_Bd._ue);}}
for(j=0;j<nq.length;j++){if(nq[j].nodeName=='error'){if(!oq){oq='<ul>';}
var pq=_ea(_sa(nq[j]));oq+='<li>'+pq+'</li>';var qq=pq.match(/<strong>\[(.+)\]<\/strong>:/);if(qq&&qq[1]&&mq){qq=qq[1].replace(/ +/g,' ').trim();var rq,matchField,parentRow,divider;if(qq.indexOf(' - ')>0){rq=qq.split(' - ',2);matchField=rq[1];rq=rq[0];}
for(var k=0;k<mq.length;k++){var sq=mq[k].getElementsByTagName('DIV');var tq=null;if(sq.length==0){tq=_sa(mq[k]);if(tq){tq=tq.replace(/\(\*\)/g,'').replace(':','').replace(/ +/g,' ').trim();}
if(tq==qq){_ha(mq[k],_Bd._ue);}
else if(matchField&&tq==matchField){parentRow=mq[k].parentNode;while(parentRow&&parentRow.tagName!='TR'){parentRow=parentRow.parentNode;}
if(parentRow&&parentRow.tagName=='TR'){while(parentRow){parentRow=parentRow.previousSibling;if(parentRow.tagName=='TR'){divider=_ra(_Bd._ve,parentRow);if(divider){if(_sa(divider)==rq){_ha(mq[k],_Bd._ue);}
break;}}}}}}
else{for(var l=0;l<sq.length;l++){tq=_sa(sq[l]);if(tq){tq=tq.replace(/\(\*\)/g,'').replace(':','').replace(/ +/g,' ').trim();}
if(tq==qq){_ha(mq[k],_Bd._ue);break;}
else if(matchField&&tq==matchField){parentRow=mq[k].parentNode;while(parentRow&&parentRow.tagName!='TR'){parentRow=parentRow.parentNode;}
if(parentRow&&parentRow.tagName=='TR'){while(parentRow){parentRow=parentRow.previousSibling;if(parentRow.tagName=='TR'){divider=_ra(_Bd._ve,parentRow);if(divider){if(_sa(divider)==rq){_ha(mq[k],_Bd._ue);}
break;}}}}
break;}}}}}}}
if(oq){oq+='</ul>';this._Sd.innerHTML=oq;lq=true;}}}
if(lq){var uq=_ra(_Bd._we,null);if(uq){this._Ka(uq,false);}
this._Ka(this._Od,true);var vq=_la(this._Cd);vq[1]-=20;if(vq[1]<0){vq[1]=0;}
scrollTo(vq[0],vq[1]);}}};_Bd.prototype._xe=function(){this._Ed=true;for(var i=0;i<this._Cd.elements.length;i++){var wq=this._Cd.elements[i];if(_ia(wq,_Bd._ye)){continue;}
var xq=this._Ud(wq);if((xq==_Bd._de)||(xq==_Bd._ze)||(xq==_Bd._ee)){wq.readOnly='readonly';_ha(wq,_Bd._Ae);}
else if((xq==_Bd._Be)||(xq==_Bd._Ce)){wq.disabled='disabled';}
else if((xq==_Bd._De)){var yq=wq.options[wq.selectedIndex];var zq=wq.options.length;for(var j=0;j<zq;j++){wq.remove(0);}
wq.options[0]=yq;_ha(wq,_Bd._Ae);}}};_Bd.prototype._je=function(){if(!this._fd){this._Fd=[];this._Gd=[];for(var i=0;i<this._Cd.elements.length;i++){var Aq=this._Cd.elements[i];var Bq=this._Ud(Aq);if((Bq==_Bd._ge)||(Bq==_Bd._Vd)){this._Fd.push(Aq);this._Gd.push(Aq.disabled);Aq.disabled=true;}}
this._fd=true;}};_Bd.prototype._Ee=function(){if(!this._fd){this._Fd=[];this._Gd=[];for(var i=0;i<this._Cd.elements.length;i++){var Cq=this._Cd.elements[i];var Dq=this._Ud(Cq);if(Dq==_Bd._Vd){this._Fd.push(Cq);this._Gd.push(Cq.disabled);Cq.disabled=true;}}
this._fd=true;}};_Bd.prototype._me=function(){if(this._fd){for(var i=0;i<this._Fd.length;i++){this._Fd[i].disabled=this._Gd[i];}
this._fd=false;}};_Bd.prototype._ie=function(Eq){if(!Eq){return null;}
var Fq=this._Ud(Eq);switch(Fq){case _Bd._de:case _Bd._Fe:case _Bd._ee:case _Bd._ge:case _Bd._Vd:return Eq.value;case _Bd._ze:return(this._Dd?new _Gb()._Ib(Eq.value):Eq.value);case _Bd._De:return(Eq.options.length>0?Eq.options[Eq.selectedIndex].value:null);case _Bd._Be:return(Eq.checked?Eq.value:null);case _Bd._Ce:return(Eq.checked?Eq.value:null);default:return null;}};_Bd.prototype._Ud=function(Gq){if(!Gq){return _Bd._he;}
if(Gq.tagName){if(Gq.tagName.toLowerCase()=='textarea'){return _Bd._ee;}
if(Gq.tagName.toLowerCase()=='select'){return _Bd._De;}
if(Gq.tagName.toLowerCase()=='input'){if(Gq.type.toLowerCase()=='text'){return _Bd._de;}
if(Gq.type.toLowerCase()=='password'){return _Bd._ze;}
if(Gq.type.toLowerCase()=='hidden'){return _Bd._Fe;}
if(Gq.type.toLowerCase()=='checkbox'){return _Bd._Be;}
if(Gq.type.toLowerCase()=='radio'){return _Bd._Ce;}
if(Gq.type.toLowerCase()=='button'){return _Bd._ge;}
if(Gq.type.toLowerCase()=='submit'){return _Bd._Vd;}}
if(Gq.tagName.toLowerCase()=='button'){return _Bd._ge;}}
return _Bd._he;};_Bd._he=0;_Bd._de=1;_Bd._ze=2;_Bd._De=3;_Bd._ee=4;_Bd._Be=5;_Bd._Ce=6;_Bd._Fe=7;_Bd._ge=8;_Bd._Vd=9;_Bd._pe=200;_Bd._ne='progress_popup';_Bd._Xd='no_ajax';_Bd._le='hide_errors_on_success';_Bd._Ae='readonly_field';_Bd._ye='preserve_editing';_Bd._te='de_label';_Bd._ue='de_error';_Bd._Pd=[150,161,166,146,155,212,216,151,161,161,165,171];_Bd._Rd=[150,161,166,146,155,212,216,151,157,157,147,155,157,213];_Bd._Td=[150,161,166,146,155,212,216,151,152,167,160,171,157,209,171];_Bd._we=[96,165,149,215,169,195,205,157];_Bd._Ge=[152,167,162,209];_Bd._He=[152,167,162,209,89,206,213,159,158,166];_Bd._ve=[96,156,149,195,169,199,214,153,167,153,166,166,170];function _Ie(Hq){_Ca.call(this,'KTDG');this._mb=Hq;this._Je=null;this._Ke=null;this._Le=null;this._Me=[];this._Ne=null;this._Oe=null;this._Pe=false;this._Qe=null;this._Re=null;this._Se=false;this._Te=null;this._Ue=null;this._Ve=null;this._We=null;this._Xe=null;this._Ye=null;this._Ze={};this._$e={};this._af=0;this._bf=0;this._cf=null;this._df=null;this._ef=null;this._gf=[0,0];this._hf();this._if();this._jf();this._kf();this._lf();this._mf();this._nf();this._of();this._pf();this._qf();this._rf();this._sf();this._tf();this._uf();addGlobal(this._Ia()+'_process_aa',_Ie._vf);}
_Ie.prototype=new _Ca('_inherit');_Ba.push(_Ie);_Ie.prototype._hf=function(){var Iq=_ra(_Ie._wf,this._mb);if(Iq&&Iq.id){this._Je=_Ca._Sa(Iq.id);}};_Ie.prototype._if=function(){var Jq=_ra(_Ie._xf,this._mb);if(Jq){var Kq=Jq.rows;for(var i=0;i<Kq.length;i++){if(_ia(Kq[i],_Ie._yf)){this._Ye=_ra(_Ie._zf,Kq[i]);if(this._Ye){_wa(this._Ye,'click',this._Af,this);}}
else{var Lq=_ra(_Ie._zf,Kq[i]);if((Lq)&&(!Lq.disabled)){this._bf++;_wa(Lq,'click',this._Bf,this);this._Ze[Lq.value]=Lq;this._$e[Lq.value]=Lq.checked;if(Lq.checked){_ha(Kq[i],_Ie._Cf);this._af++;}}}}
if((this._Ye)&&(this._Ye.checked)){this._Df(true);}}};_Ie.prototype._jf=function(){var Mq=_ra(_Ie._Ef,this._mb);if(Mq){this._Ue=[];this._Te=new _db(_Ie._Ff,true,false,true);this._Te._sb(_Ie._Gf);var i;var Nq=_qa(_Ie._Hf,Mq);for(i=0;i<Nq.length;i++){var Oq=this._Pa(Nq[i]);this._Ue.push(Oq);}
var Pq=_ra(_Ie._xf,this._mb);if(Pq){var Qq=Pq.rows;for(i=0;i<Qq.length;i++){if(!_ia(Qq[i],_Ie._yf)){var Rq=_ra(_Ie._If,Qq[i]);if(Rq){_wa(Rq,'click',this._Jf,this);}}}}}};_Ie.prototype._lf=function(){var Sq=_ra(_Ie._Kf,this._mb);if(Sq){this._Ke=_ra(_Ie._Lf,Sq);this._Le=_ra(_Ie._Mf,Sq);if(this._Ke&&this._Le){_wa(this._Ke,'focus',this._Nf,this);_wa(document,'click',this._Of,this);var Tq=_qa(_Ie._Lf,this._Le);for(var i=0;i<Tq.length;i++){var Uq=Tq[i];if(Uq.type=='checkbox'){_wa(Uq,'click',this._Pf,this);this._Me.push(Uq);}}}}};_Ie.prototype._kf=function(){var Vq=_qa(_Ie._Qf,this._mb);for(var i=0;i<Vq.length;i++){_wa(Vq[i],'change',this._Rf,this);}};_Ie.prototype._mf=function(){this._Oe=_ra(_Ie._Sf,this._mb);if(this._Oe){this._Pe=this._Ma(this._Oe);}
this._Ne=_ra(_Ie._Tf,this._mb);if(this._Ne){_wa(this._Ne,'click',this._Uf,this);}};_Ie.prototype._nf=function(){this._Re=_ra(_Ie._Vf,this._mb);if(this._Re){this._Se=this._Ma(this._Re);_wa(document,'mousedown',this._Wf,this);_wa(document,'mouseup',this._Xf,this);_wa(document,'mousemove',this._Yf,this);}
this._Qe=_ra(_Ie._Zf,this._mb);if(this._Qe){_wa(this._Qe,'click',this._$f,this);}};_Ie.prototype._of=function(){this._Ve=_ra(_Ie._ag,this._mb);this._We=_ra(_Ie._bg,this._mb);if(this._Ve){_wa(this._Ve,'change',this._cg,this);}
this._Xe=[];var Wq=_ra(_Ie._dg,this._mb);if(Wq){var Xq=_qa(_Ie._eg,Wq);for(var i=0;i<Xq.length;i++){this._Xe.push(this._Pa(Xq[i]));}
if(this._We){_wa(this._We,'click',this._fg,this);}}};_Ie.prototype._pf=function(){if(!KTConfig['data_editor_use_popups']){return;}
var Yq=_qa(_Ie._hg,this._mb);var Zq=_qa(_Ie._ig,this._mb);Yq=Yq.concat(Zq);for(var i=0;i<Yq.length;i++){if(Yq[i].rel=='external'||_ia(Yq[i],_Ie._jg)||_ia(Yq[i],_Ie._kg)||_ia(Yq[i],_Ie._lg)||_ia(Yq[i],_Ie._mg)){continue;}
_wa(Yq[i],'click',this._ng,this);}};_Ie.prototype._qf=function(){var $q=_qa(_Ie._og,this._mb);for(var i=0;i<$q.length;i++){var ar=_ra(_Ie._pg,$q[i]);var br=_ra(_Ie._qg,$q[i]);if(ar&&br){_wa(ar,'click',this._rg,this);_wa(ar,'selectstart',function(e){_Aa(e);},this);_wa(ar,'mousedown',function(e){_Aa(e);},this);}
if((br)&&(br.type=='checkbox')){_wa(br,'click',this._sg,this);if(br.checked){_ha($q[i],_Ie._tg);}}}};_Ie.prototype._rf=function(){var cr=_qa(_Ie._ug,this._mb);var dr=_qa(_Ie._vg,this._mb);var i;for(i=0;i<cr.length;i++){_wa(cr[i],'click',this._wg,this);}
for(i=0;i<dr.length;i++){_wa(dr[i],'click',this._wg,this);}};_Ie.prototype._sf=function(){var er=_qa(_Ie._xg,this._mb);for(var i=0;i<er.length;i++){_wa(er[i],'click',this._yg,this);}};_Ie.prototype._tf=function(){var fr=_qa(_Ie._zg,this._mb);for(var i=0;i<fr.length;i++){_wa(fr[i],'click',this._Ag,this);}};_Ie.prototype._uf=function(){var gr=_ra(_Ie._Bg,this._mb);if(gr&&gr.id){_wa(gr,'change',this._Cg,this);var hr=gr.selectedIndex||0;for(var i=0;i<gr.options.length;i++){var ir=this._mb.getElementsByClassName(gr.id+'_'+gr.options[i].value);for(var j=0;j<ir.length;j++){this._Ka(ir[j],hr==i);}}}};_Ie.prototype._Cg=function(e){var jr=_va(e);if(jr.id){var kr=jr.selectedIndex||0;for(var i=0;i<jr.options.length;i++){var lr=this._mb.getElementsByClassName(jr.id+'_'+jr.options[i].value);for(var j=0;j<lr.length;j++){this._Ka(lr[j],kr==i);}}}};_Ie.prototype._Rf=function(e){var mr=_va(e);if(mr.name){var nr=_ra(_Ie._Dg,this._mb);if(nr&&nr.id){nr=_Ca._Sa(nr.id);if(nr){nr._je();}
window.location='?'+mr.name+'='+mr.options[mr.selectedIndex].value;}}};_Ie.prototype._Nf=function(){var or=_ma(this._Ke);this._Ka(this._Le,true);if(this._Le.offsetWidth<or[0]){this._Le.style.width=or[0]+'px';}};_Ie.prototype._Pf=function(e){var i,element=_va(e);if(_ia(element,_Ie._Eg)){for(i=0;i<this._Me.length;i++){this._Me[i].checked=element.checked;this._sg({target:this._Me[i]});}}
else{var pr=true;for(i=0;i<this._Me.length;i++){if(_ia(this._Me[i],_Ie._Eg)){this._Me[i].checked=pr;this._sg({target:this._Me[i]});}
else{if(!this._Me[i].checked){pr=false;}}}}};_Ie.prototype._Of=function(e){var qr=_va(e);var rr=true;while(qr){if(qr==this._Ke||qr==this._Le){rr=false;break;}
qr=qr.parentNode;}
if(rr){this._Ka(this._Le,false);}};_Ie.prototype._rg=function(e){var sr=_va(e);if(sr){var tr=sr.parentNode;while((tr!=null)&&(tr.tagName!='DIV')&&(!_ia(tr,_Ie._Fg))){tr=tr.parentNode;}
var ur=_ra(_Ie._qg,tr);if(ur){if(ur.disabled){return;}
if(ur.type=='checkbox'){if(isIE()){ur.checked=!ur.checked;}
_xa(ur);if(ur.checked){_ha(tr,_Ie._tg);}
else{_ja(tr,_Ie._tg);}
ur.focus();}}}};_Ie.prototype._sg=function(e){var vr=_va(e);if(vr){var wr=vr.parentNode;while((wr!=null)&&(wr.tagName!='DIV')&&(!_ia(wr,_Ie._Fg))){wr=wr.parentNode;}
if(vr.checked){_ha(wr,_Ie._tg);}
else{_ja(wr,_Ie._tg);}}};_Ie.prototype._Uf=function(){if(this._Oe){this._Pe=!this._Pe;this._Ka(this._Oe,this._Pe);if(this._Pe){_ha(this._Ne,_Ie._Gg);}
else{_ja(this._Ne,_Ie._Gg);}}};_Ie.prototype._$f=function(){if(this._Re){this._Se=!this._Se;this._Ka(this._Re,this._Se);if(this._Se){_ha(this._Qe,_Ie._Gg);}
else{_ja(this._Qe,_Ie._Gg);}}};_Ie.prototype._Wf=function(e){var xr=_va(e);var yr=_ua(e);if(_ia(xr,_Ie._Hg)){while(xr&&!_ia(xr,_Ie._Fg)){xr=xr.parentNode;}
if(_ia(xr,_Ie._Fg)){var zr=xr.parentNode;var Ar=_la(zr);var Br=_oa();var Cr=_la(xr);var Dr=yr.clientX-Cr[0]+Br[0];var Er=yr.clientY-Cr[1]+Br[1];this._df=xr;this._gf=[Dr,Er];_ha(this._Re,_Ie._Ig);_ha(this._df,_Ie._Jg);zr.removeChild(this._df);this._df.style.left=(yr.clientX-Ar[0]+Br[0]-Dr)+'px';this._df.style.top=(yr.clientY-Ar[1]+Br[1]-Er)+'px';zr.appendChild(this._df);_Aa(e);_za(e);}}};_Ie.prototype._Xf=function(){if(this._df){if(this._ef){_ja(this._ef,_Ie._Kg);this._df.parentNode.removeChild(this._df);this._ef.parentNode.insertBefore(this._df,this._ef);}
_ja(this._Re,_Ie._Ig);_ja(this._df,_Ie._Jg);_ja(this._df,_Ie._Kg);this._df.style.left='';this._df.style.top='';this._df=null;this._ef=null;}};_Ie.prototype._Yf=function(e){if(this._df){var Fr=_ua(e);var Gr=_la(this._Re);var Hr=_ma(this._Re);var Ir=_ma(this._df);var Jr=_oa();var Kr=Fr.clientX-Gr[0]+Jr[0];var Lr=Fr.clientY-Gr[1]+Jr[1];var Mr=Math.min(Hr[0]-Ir[0],Math.max(0,Kr-this._gf[0]));var Nr=Math.min(Hr[1]-Ir[1],Math.max(0,Lr-this._gf[1]));this._df.style.left=Mr+'px';this._df.style.top=Nr+'px';if(this._ef){_ja(this._ef,_Ie._Kg);}
this._ef=null;for(var i=0;i<this._Re.childNodes.length;i++){var Or=this._Re.childNodes[i];if(_ia(Or,_Ie._Fg)&&!_ia(Or,_Ie._Jg)){for(var j=0;j<Or.childNodes.length;j++){if(_ia(Or.childNodes[j],_Ie._Hg)){if(Kr>=Or.offsetLeft+Or.childNodes[j].offsetLeft&&Lr>=Or.offsetTop+Or.childNodes[j].offsetTop&&Kr<=Or.offsetLeft+Or.childNodes[j].offsetLeft+Or.childNodes[j].offsetWidth&&Lr<=Or.offsetTop+Or.childNodes[j].offsetTop+Or.childNodes[j].offsetHeight){this._ef=Or;break;}}}
if(this._ef){break;}}}
if(this._ef){_ha(this._df,_Ie._Kg);_ha(this._ef,_Ie._Kg);}
else{_ja(this._df,_Ie._Kg);}
_Aa(e);_za(e);}};_Ie.prototype._Jf=function(e){if(this._Te){var Pr=_va(e);var Qr={};var i;if(Pr){Qr=this._Pa(_ra(_Ie._Lg,Pr));}
var Rr=[];for(i=0;i<this._Ue.length;i++){var Sr=this._Ue[i];var Tr=_aa(Sr['hide'],Qr);if(Tr&&Tr=='true'){continue;}
Rr.push(Sr);}
var Ur='<ul>';for(i=0;i<Rr.length;i++){var Vr=Rr[i];var Wr=_aa(Vr['href'],Qr);var Xr=_ca(_aa(Vr['confirm'],Qr));var Yr=_ca(_aa(Vr['prompt_variable'],Qr));var Zr=_ca(_aa(Vr['prompt_value'],Qr));var $r=_aa(Vr['disable'],Qr);if(i!=Rr.length-1){Ur+='<li class="wb">';}
else{Ur+='<li>';}
if($r&&$r=='true'){Ur+='<span>'+Vr['title']+'</span></li>';}
else{var as=_aa(Vr['plain_link'],Qr);if(as=='true'){Ur+='<a href="'+Wr+'" target="_blank">';}
else{var bs='false';var cs=_aa(Vr['popup'],Qr);if(cs=='true'){bs='true';}
Ur+='<a href="javascript:stub()"';Ur+=' onclick="getGlobal(\''+this._Ia()+'_process_aa\').call(null, \''+this._Ia()+'\', \''+Wr+'\', '+(Yr?'\''+Yr+'\'':'null')+', '+(Zr?'\''+Zr+'\'':'null')+', '+(Xr?'\''+Xr+'\'':'null')+', '+bs+');"';Ur+='>';}
Ur+=Vr['title'];Ur+='</a></li>';}}
Ur+='</ul>';this._Te._yb(Ur);this._Te._Bb(Pr);}
_za(e);};_Ie.prototype._fg=function(e){if(this._Ve){var ds=this._Ve.options[this._Ve.selectedIndex].value;for(var i=0;i<this._Xe.length;i++){var es=this._Xe[i];if((es['value'])&&(es['value']==ds)){if(es['confirm']){es['confirm']=es['confirm'].replace("\\n","\n");if(es['prompt_value']){var fs;while(true){fs=prompt(_aa(es['confirm'],{'count':this._af}),'');if(fs===null){_Aa(e);return;}
if(es['prompt_value']==fs){break;}}}
else if(!confirm(_aa(es['confirm'],{'count':this._af}))){_Aa(e);}}
return;}}}};_Ie.prototype._ng=function(e){var gs=_va(e);while(gs&&!gs.href){gs=gs.parentNode;}
_Aa(e);var hs=new _bb();hs._cb(gs.href,'status=1,toolbar=0,location=0,resizable=0,scrollbars=1',screen.width-100,screen.height-200);};_Ie.prototype._cg=function(){if(this._We&&this._Ve){var is=true;var js=this._Ve.options[this._Ve.selectedIndex].value;for(var i=0;i<this._Xe.length;i++){var ks=this._Xe[i];if((ks['value'])&&(ks['value']==js)){if(ks['requires_selection']=='false'){is=false;}
break;}}
if((this._Ve.selectedIndex==0)||((this._af==0)&&is)){this._We.disabled='disabled';}
else{this._We.disabled=null;}}};_Ie.prototype._Mg=function(ls,ms){var ns=this._$e[ms.value];var os=ms.checked;if((os)&&(!ns)){_ha(ls,_Ie._Cf);this._af++;this._$e[ms.value]=true;this._cg();}
else if((!os)&&(ns)){_ja(ls,_Ie._Cf);this._af--;this._$e[ms.value]=false;this._cg();}
if(this._Ye){this._Ye.checked=(this._af==this._bf);}};_Ie.prototype._Df=function(ps){for(var qs in this._Ze){var rs=this._Ze[qs];var ss=rs.parentNode;while((ss!=null)&&(ss.tagName!='TR')){ss=ss.parentNode;}
rs.checked=ps;this._Mg(ss,rs);}};_Ie.prototype._Bf=function(e){var ts=_va(e);var us=_ua(e);var vs=ts.parentNode;while((vs!=null)&&(vs.tagName!='TR')){vs=vs.parentNode;}
this._Mg(vs,ts);if(us.shiftKey){var ws=false;for(var xs in this._Ze){if(xs==ts.value){break;}
var ys=this._Ze[xs];if(!ws){if(ys.checked==ts.checked){ws=true;}}
else{vs=ys.parentNode;while((vs!=null)&&(vs.tagName!='TR')){vs=vs.parentNode;}
ys.checked=ts.checked;this._Mg(vs,ys);}}}};_Ie.prototype._Af=function(e){var zs=_va(e);this._Df(zs.checked);};_Ie.prototype._Ng=function(As,Bs,Cs,Ds,Es){if(Ds){if(Bs||Cs){var Fs;while(true){Fs=prompt(Ds,'');if(Fs===null){return;}
if(Cs){if(Cs==Fs){break;}}
else if(Fs){break;}}
if(Bs){var Gs={};Gs[Bs]=Fs;As=_aa(As,Gs);}}
else{if(!confirm(Ds)){return;}}}
if(Es){if(!this._cf){this._cf=new _db(_Ie._Og,true,true,true);this._cf._sb(_Ie._Pg);this._cf._tb(true);}
this._cf._yb('<iframe src="'+As+'" frameborder="0" allowfullscreen></iframe>');var Hs=_na();this._cf._wb(Hs[0]-_Ie._Qg);this._cf._xb(Hs[1]-_Ie._Rg);var Is=this._cf;setTimeout(function(){Is._Db();},0);this._Te._Eb();return;}
if(this._Je){this._Je._je();}
var Js=new _$b(false,true,false);Js._lc(As,false,null,this._Sg,this);};_Ie.prototype._wg=function(e){var Ks=_va(e);var Ls=_ia(Ks,_Ie._Tg);if(Ls){_ja(Ks,_Ie._Tg);_ha(Ks,_Ie._Ug);}
else{_ja(Ks,_Ie._Ug);_ha(Ks,_Ie._Tg);}
if(Ks.id){var Ms=_qa('.'+Ks.id,this._mb);if(Ms){for(var i=0;i<Ms.length;i++){this._Ka(Ms[i],Ls);}}
_Aa(e);}};_Ie.prototype._yg=function(e){var Ns=_va(e);if(Ns.href){var Os=this;var Ps=new Image();Ps.onload=function(){if(!Os._cf){Os._cf=new _db(_Ie._Og,true,true,true);Os._cf._sb(_Ie._Pg);Os._cf._tb(true);}
Os._cf._zb(Ps);var Qs=_na(),w=Ps.width,h=Ps.height;if(w>0&&h>0){if(h>Qs[1]){h=Math.min(h,Qs[1]-_Ie._Rg);Ps.style.height=h+'px';}
else{w=Math.min(w,Qs[0]-_Ie._Qg);Ps.style.width=w+'px';}}
Os._cf._Db();};Ps.src=Ns.href;}
_Aa(e);};_Ie.prototype._Ag=function(e){var Rs=_va(e);if(Rs.href){var Ss=this;var Ts=document.createElement('VIDEO');Ts.onloadedmetadata=function(){if(!Ss._cf){Ss._cf=new _db(_Ie._Og,true,true,true);Ss._cf._sb(_Ie._Pg);Ss._cf._tb(true);}
Ss._cf._zb(Ts);var Us=_na(),w=Ts.videoWidth,h=Ts.videoHeight;if(w>0&&h>0){if(h>Us[1]){h=Math.min(h,Us[1]-_Ie._Rg);Ts.style.height=h+'px';}
else{w=Math.min(w,Us[0]-_Ie._Qg);Ts.style.width=w+'px';}}
Ss._cf._Db();};Ts.controls=true;Ts.autoplay=true;Ts.src=Rs.href;}
_Aa(e);};_Ie.prototype._Sg=function(Vs,Ws){if(Vs){var Xs;if((Vs.documentElement)&&(Vs.documentElement.nodeName=='success')){Xs=Vs.documentElement.childNodes;for(var i=0;i<Xs.length;i++){if(Xs[i].nodeName=='location'){window.location=_sa(Xs[i]);return;}}}
if((Vs.documentElement)&&(Vs.documentElement.nodeName=='failure')){if(this._Je){this._Je._re(Vs);this._Je._me();}
this._Te._Eb();return;}}
if(!Ws){alert(KTLanguagePack['kta_unexpected_response_error']);}
this._Je._me();};_Ie._vf=function(Ys,Zs,$s,at,bt,ct){var dg=_Ca._Sa(Ys);if(dg){dg._Ng(Zs,$s,at,bt,ct);}};_Ie._Vg=[150,161,166,146,154,201,197,175,167,153,162,167,157,213];_Ie._Dg=[152,167,162,209,100,200,213,170,162,151,150,158,158];_Ie._wf=[152,167,162,209,100,200,213,170,162,151,150,158];_Ie._Qf=[150,161,166,146,154,201,204,103,168,157,158,156,155,215,101,148,203,159,152,213,174,160,171,150,158,203,168];_Ie._Kf=[150,161,166,146,154,201,204,103,169,156,96,155,159,201,150,163,201,154,171,197,159];_Ie._Lf=[155,166,160,217,170];_Ie._Mf=[150,161,166,146,154,201,204,151,168,157,147,169,155,203,150,156,197,178,158,212];_Ie._Tf=[150,161,166,146,154,201,204,103,169,156,96,155,159,201,150,145,200,175,154,208,154,156,155,146,162,207,164,207,146,148,95,148,153,158,143,202,159,206,218,157,167,171];_Ie._Zf=[150,161,166,146,154,201,204,103,169,156,96,155,159,201,150,145,200,175,154,208,154,156,155,146,162,207,164,207,146,148,95,148,153,158,143,199,165,206,219,165,163,171];_Ie._Sf=[150,161,166,146,154,201,204,151,150,156,168,152,166,198,156,148,195,159,162,206,171,156,169,166];_Ie._Vf=[150,161,166,146,154,201,204,151,150,156,168,152,166,198,156,148,195,156,168,206,172,164,165,166];_Ie._Bg=[165,157,156,201,153,214,148,156,156,158,145,155,153,215,156,143,212,158,171,203,166,155];_Ie._ag=[150,161,166,146,154,201,200,103,168,157,158,156,155,215];_Ie._dg=[167,164,94,200,157,196,197,153,152,172,155,166,166,214,150,147,211,167,159,203,158,172,169,148,170,207,165,210];_Ie._eg=[158,161,94,206,169,193,214,153,167,153,159,170];_Ie._bg=[150,161,166,146,154,201,200,103,158,166,162,172,172];_Ie._xf=[150,161,166,146,154,201,149,172,150,154,158,156];_Ie._zf=[166,156,94,200,157,193,217,157,161,157,149,171,167,213,102,153,210,169,174,214];_Ie._Ef=[167,164,94,200,157,193,199,156,153,161,166,160,167,209,152,156,195,166,158,208,172,150,171,152,163,214,162,197,215,152];_Ie._Hf=[158,161,94,206,169,193,214,153,167,153,159,170];_Ie._If=[166,156,95,197,100,195,202,156,158,172,155,166,166,196,163];_Ie._Lg=[165,168,145,210,100,204,217,151,165,153,164,152,165,214];_Ie._hg=[166,170,94,200,157,193,202,153,169,153,97,171,156,146,152];_Ie._ig=[166,170,94,200,157,193,205,170,164,173,162,150,160,200,152,148,201,171,104,214,155,102,152];_Ie._og=[150,161,166,146,154,201,197,164,171,151,162,152,161,213];_Ie._pg=[158,153,146,201,162];_Ie._qg=[155,166,160,217,170];_Ie._ug=[96,156,151,195,155,218,214,153,163,156];_Ie._vg=[96,156,151,195,153,209,210,164,150,168,165,156];_Ie._xg=[96,156,151,195,166,212,203,174,158,157,169];_Ie._zg=[96,156,151,195,166,212,203,174,158,157,169,150,174,204,155,149,211];_Ie._Ff='addmenu';_Ie._Wg='||';_Ie._Xg='=';_Ie._yf='dg_header';_Ie._Cf='dg_selected';_Ie._Gf='dg_additional_menu';_Ie._jg='additional';_Ie._kg='no_popup';_Ie._lg='dg_preview';_Ie._mg='dg_preview_video';_Ie._Fg='dg_lv_pair';_Ie._tg='selected';_Ie._Gg='dgf_selected';_Ie._Eg='dgf_everywhere';_Ie._Tg='dg_expand';_Ie._Ug='dg_collapse';_Ie._Hg='dg_move_handle';_Ie._Ig='dg_moving';_Ie._Jg='dg_moving_column';_Ie._Kg='dg_snap';_Ie._Og='grid_popup';_Ie._Pg='grid_layer';_Ie._Qg=300;_Ie._Rg=100;function _Yg(dt,et){_Ca.call(this,'KTFUC');this._mb=dt;this._Cd=et;this._Zg=null;this._$g=[];this._ah=false;this._bh=null;this._ch=null;this._dh=null;this._eh=null;this._fh=null;this._gh=null;this._ih=false;this._jh=null;this._kh=false;this._lh=null;this._mh=null;this._nh=null;this._oh=null;this._cf=null;this._ph=null;this._qh=null;this._rh=null;this._sh=null;this._th();}
_Yg.prototype=new _Ca('_inherit');_Ba.push(_Yg);_Yg.prototype._th=function(){var ft=_qa(_Yg._uh,this._mb);for(var i=0;i<ft.length;i++){if(ft[i].type=='text'){this._bh=ft[i];}
else if(ft[i].type=='hidden'){this._ch=ft[i];}
else if(ft[i].type=='button'){if(_ia(ft[i],_Yg._vh)){this._dh=ft[i];_wa(this._dh,'click',this._wh,this);}
else if(_ia(ft[i],_Yg._xh)){this._eh=ft[i];_wa(this._eh,'click',this._yh,this);}
else if(_ia(ft[i],_Yg._zh)){this._fh=ft[i];_wa(this._fh,'click',this._Ah,this);}
else if(_ia(ft[i],_Yg._Bh)){this._gh=ft[i];_wa(this._gh,'click',this._Ch,this);}}}
var gt=this._Pa(_ra(_Yg._Dh,this._mb));for(var ht in gt){if(ht=='title'){this._Zg=gt[ht];}
else if(ht=='accept'){if(gt[ht].trim().length>0){this._$g=gt[ht].split(_Yg._Eh);for(var j=0;j<this._$g.length;j++){this._$g[j]=this._$g[j].trim();if(this._$g[j]=='jpg'){this._$g.push('jpeg');}}}}
else if(ht=='multiple'){if(gt[ht]=='true'){this._ah=true;}}
else if(ht=='preview_url'){this._lh=gt[ht];if(this._lh.indexOf('?')>=0){this._lh+='&';}
else{this._lh+='?';}
this._lh+='rand='+new Date().getTime();}
else if(ht=='preview_use_window'){this._mh=(gt[ht]=='true');}
else if(ht=='preview_use_video'){this._nh=(gt[ht]=='true');}
else if(ht=='preview_window_size'){this._oh=_ba(gt[ht]);}
else if(ht=='download_url'){this._ph=gt[ht];}
else if(ht=='on_upload_started'){this._qh=gt[ht];}
else if(ht=='on_upload_finished'){this._rh=gt[ht];}
else if(ht=='on_upload_cancelled'){this._sh=gt[ht];}}};_Yg.prototype._Fh=function(){if(this._Zg){return this._Zg;}
return '';};_Yg.prototype._Gh=function(){return this._$g;};_Yg.prototype._Hh=function(){return this._ah;};_Yg.prototype._Ih=function(){return this._ih;};_Yg.prototype._wh=function(){var it=_Ca._Ta('KTFUC');if(isIE()){for(var i=0;i<it.length;i++){if(it[i]._Ih()){alert(KTLanguagePack['ktfuc_ie_not_supported']);return;}}}
for(var j=0;j<it.length;j++){if(it[j]._kh){it[j]._Jh();}}
if(!this._jh){this._jh=new _db(null,false,true,false);this._jh._sb('upload_layer');}
this._jh._yb('');this._jh._wb('');var jt=document.createElement('DIV');new _Kh(jt,this);this._jh._zb(jt);this._jh._Db(this._bh);this._kh=true;this._Lh(true);if(this._Cd){this._Cd._Ee();}};_Yg.prototype._yh=function(){if(this._bh&&this._ch){this._bh.value='';this._ch.value='';}
if(this._eh){this._Ka(this._eh,false);}
if(this._fh){this._Ka(this._fh,false);}
if(this._gh){this._Ka(this._gh,false);}};_Yg.prototype._Ah=function(e){if(this._lh){var kt=_na(),w,h,ratio;if(this._mh){if(!this._cf){this._cf=new _db(_Yg._Mh,true,true,true);this._cf._sb(_Yg._Nh);this._cf._tb(true);}
this._cf._yb('<iframe src="'+this._lh+'" frameborder="0" allowfullscreen></iframe>');w=kt[0]-_Yg._Oh;h=kt[1]-_Yg._Ph;if(this._oh){w=this._oh[0];h=this._oh[1];ratio=w/h;if(h>kt[1]-_Yg._Ph){h=kt[1]-_Yg._Ph;w=h*ratio;}
else if(w>kt[0]-_Yg._Oh){w=kt[0]-_Yg._Oh;h=w/ratio;}}
this._cf._wb(w);this._cf._xb(h);this._cf._Db(null);_za(e);}
else if(this._nh){var lt=document.createElement('VIDEO');_wa(lt,'loadedmetadata',this._Qh,this);lt.controls=true;lt.autoplay=true;lt.src=this._lh;}
else{var nt=document.createElement('IMG');_wa(nt,'load',this._Rh,this);nt.src=this._lh;}}};_Yg.prototype._Rh=function(e){var ot=_na(),w,h,previewImage=_va(e);w=previewImage.width;h=previewImage.height;if(w>0&&h>0){if(h>ot[1]){h=Math.min(h,ot[1]-_Yg._Ph);previewImage.style.height=h+'px';}
else{w=Math.min(w,ot[0]-_Yg._Oh);previewImage.style.width=w+'px';}
if(!this._cf){this._cf=new _db(_Yg._Mh,true,true,true);this._cf._sb(_Yg._Nh);}
this._cf._yb('');this._cf._zb(previewImage);this._cf._Db(null);_za(e);}};_Yg.prototype._Qh=function(e){var pt=_na(),w,h,previewVideo=_va(e);w=previewVideo.videoWidth;h=previewVideo.videoHeight;if(w>0&&h>0){if(h>pt[1]){h=Math.min(h,pt[1]-_Yg._Ph);previewVideo.style.height=h+'px';}
else{w=Math.min(w,pt[0]-_Yg._Oh);previewVideo.style.width=w+'px';}
if(!this._cf){this._cf=new _db(_Yg._Mh,true,true,true);this._cf._sb(_Yg._Nh);}
this._cf._yb('');this._cf._zb(previewVideo);this._cf._Db(null);_za(e);}};_Yg.prototype._Ch=function(){if(this._ph){var qt=document.createElement('IFRAME');qt.style.position='absolute';qt.style.left='-10000px';qt.style.top='-10000px';document.body.appendChild(qt);qt.src=this._ph;}};_Yg.prototype._Sh=function(){this._jh._wb(this._bh.offsetWidth-4);this._jh._Db(this._bh);this._jh._Fb();this._kh=false;if(this._qh){eval(this._qh+'(\''+this._mb.id+'\')');}
this._bh.focus();};_Yg.prototype._Jh=function(){this._Lh(false);if(this._jh){this._jh._Eb();}
if(this._Cd){var rt=_Ca._Ta('KTFUC');for(var i=0;i<rt.length;i++){if((rt[i]._Ih()&&(rt[i]._Cd)&&(rt[i]._Cd.id==this._Cd.id))){return;}}
this._Cd._me();}
this._bh.focus();};_Yg.prototype._Th=function(){this._Lh(false);if(this._Cd){var st=_Ca._Ta('KTFUC');var tt=true;for(var i=0;i<st.length;i++){if((st[i]._Ih()&&(st[i]._Cd)&&(st[i]._Cd.id==this._Cd.id))){tt=false;break;}}
if(tt){this._Cd._me();}}
if(this._sh){eval(this._sh+'(\''+this._mb.id+'\')');}};_Yg.prototype._Uh=function(ut,vt){if(this._bh&&this._ch){if(ut.indexOf('.jpeg')==ut.length-5){ut=ut.substring(0,ut.length-5)+'.jpg';}
this._bh.value=ut;this._ch.value=vt;}
if(this._eh){this._Ka(this._eh,true);}
if(this._fh){this._Ka(this._fh,false);}
if(this._gh){this._Ka(this._gh,false);}
this._Lh(false);if(this._jh){this._jh._Eb();}
if(this._Cd){var wt=_Ca._Ta('KTFUC');var xt=true;for(var i=0;i<wt.length;i++){if((wt[i]._Ih()&&(wt[i]._Cd)&&(wt[i]._Cd.id==this._Cd.id))){xt=false;break;}}
if(xt){this._Cd._me();}}
if(this._rh){eval(this._rh+'(\''+this._mb.id+'\')');}};_Yg.prototype._Lh=function(yt){if(this._dh){this._dh.disabled=(yt?'disabled':null);}
if(this._eh){this._eh.disabled=(yt?'disabled':null);}
this._ih=yt;if(!yt){this._kh=false;}};_Yg._Vh='ktfu_window';_Yg._Mh='preview';_Yg._Oh=300;_Yg._Ph=100;_Yg._Eh=',';_Yg._uh=[155,166,160,217,170];_Yg._Dh=[150,161,166,146,160,213,197,168,150,170,147,164,171];_Yg._vh='de_fu_upload';_Yg._xh='de_fu_remove';_Yg._zh='de_fu_preview';_Yg._Bh='de_fu_download';_Yg._Nh='preview_layer';function _Wh(zt){_Ca.call(this,'KTDE');this._mb=zt;this._Cd=null;this._Xh={};this._Yh={};this._Zh={};this._$h=[];this._ai=[];this._bi();this._qf();this._rf();this._ci();this._di();this._ei();this._fi();this._pf();this._if();this._gi();for(var At in this._Yh){this._hi(At);}
if((this._Cd)&&(_ia(this._mb,_Wh._ji))){this._Cd._xe();}}
_Wh.prototype=new _Ca('_inherit');_Ba.push(_Wh);_Wh.prototype._bi=function(){var Bt=null;var Ct=this._mb.parentNode;while(Ct!=null){if(Ct.tagName=='FORM'){Bt=Ct;break;}
Ct=Ct.parentNode;}
if(Bt&&Bt.id){this._Cd=_Ca._Sa(Bt.id);_wa(document,'keydown',this._sd,this);var Dt=this._Cd._$d();var Et=false;for(var i=0;i<Dt.length;i++){if(!Et&&(Dt[i].name=='save_default'||Dt[i].name=='save_and_stay'||Dt[i].name=='save_and_edit'||Dt[i].name=='save_and_add')){Dt[i].value+=' (Ctrl+S)';Et=true;}
else if(Dt[i].name=='save_and_close'){Dt[i].value+=' (Ctrl+Shift+S)';}}}};_Wh.prototype._ce=function(){if(this._Cd){this._Cd._ce();}};_Wh.prototype._sd=function(e){var Ft=_ua(e);var Gt=Ft.keyCode;if((Gt==83)&&(Ft.ctrlKey||Ft.metaKey)){if(this._Cd){if(Ft.shiftKey){this._Cd._be('save_and_close');}
else{this._Cd._be('save_default','save_and_stay','save_and_edit','save_and_add');}
_Aa(Ft);}}};_Wh.prototype._qf=function(){var Ht=_qa(_Wh._ki,this._mb);for(var i=0;i<Ht.length;i++){var It=_ra(_Wh._li,Ht[i]);if(!It){It=_ra(_Wh._mi,Ht[i]);}
var Jt=_ra(_Wh._ni,Ht[i]);if(It&&Jt){if(Jt.disabled){if(Jt.name){_ha(It,_Wh._oi);}}
else{It.style.cursor='pointer';}
_wa(It,'click',this._rg,this);_wa(It,'selectstart',this._pi,this);_wa(It,'mousedown',this._pi,this);}
if((Jt)&&(Jt.type=='checkbox')){_wa(Jt,'click',this._sg,this);if(Jt.checked){_ha(It,_Wh._qi);}}}};_Wh.prototype._rf=function(){var Kt=_qa(_Wh._ri,this._mb);var Lt=_qa(_Wh._si,this._mb);var i;for(i=0;i<Kt.length;i++){_wa(Kt[i],'click',this._wg,this);}
for(i=0;i<Lt.length;i++){_wa(Lt[i],'click',this._wg,this);}};_Wh.prototype._ci=function(){var Mt=_qa(_Wh._ti,this._mb);for(var i=0;i<Mt.length;i++){new _Yg(Mt[i],this._Cd);}};_Wh.prototype._di=function(){var Nt=_qa(_Wh._ui,this._mb);for(var i=0;i<Nt.length;i++){var Ot=_qa(_Wh._vi,Nt[i]);var Pt=null;var Qt=[];var Rt=[];var St=null;var j;for(j=0;j<Ot.length;j++){if(!Pt){Pt=Ot[j].name;}
if(Ot[j].type=='radio'){_wa(Ot[j],'click',this._wi,this);Rt.push(Ot[j].id);if(Ot[j].checked){St=Ot[j].id;}}}
for(j=0;j<Rt.length;j++){var Tt=this._mb.getElementsByClassName(Rt[j]);for(var k=0;k<Tt.length;k++){Qt.push(Tt[k]);}
this._Zh[Rt[j]]=Pt;}
this._Xh[Pt]=Qt;this._Yh[Pt]=St;}};_Wh.prototype._fi=function(){var Ut=_qa(_Wh._xi,this._mb);for(var i=0;i<Ut.length;i++){if(Ut[i].id){_wa(Ut[i],'click',this._yi,this);var Vt=Ut[i].id;var Wt=[Vt+'_on',Vt+'_off'];var Xt=[];for(var j=0;j<Wt.length;j++){var Yt=this._mb.getElementsByClassName(Wt[j]);for(var k=0;k<Yt.length;k++){Xt.push(Yt[k]);}
this._Zh[Wt[j]]=Vt;}
this._Xh[Vt]=Xt;this._Yh[Vt]=Ut[i].checked?Wt[0]:Wt[1];}}};_Wh.prototype._ei=function(){var Zt=_qa(_Wh._zi,this._mb);for(var i=0;i<Zt.length;i++){if(Zt[i].id){_wa(Zt[i],'change',this._Ai,this);var $t=Zt[i].id;var au=[];var bu=[];var j;for(j=0;j<Zt[i].options.length;j++){bu.push($t+'_'+Zt[i].options[j].value);}
for(j=0;j<bu.length;j++){var cu=this._mb.getElementsByClassName(bu[j]);for(var k=0;k<cu.length;k++){au.push(cu[k]);}
this._Zh[bu[j]]=$t;}
this._Xh[$t]=au;this._Yh[$t]=bu[Zt[i].selectedIndex];}}};_Wh.prototype._pf=function(){if(!KTConfig['data_editor_use_popups']){return;}
var du=_qa(_Wh._Bi,this._mb);for(var i=0;i<du.length;i++){_wa(du[i],'click',this._ng,this);}};_Wh.prototype._if=function(){var eu=_qa(_Wh._Ci,this._mb);for(var i=0;i<eu.length;i++){var fu=_ra(_Wh._Di,eu[i]);if(fu){_wa(fu,'click',this._Ei,this);}}};_Wh.prototype._gi=function(){this._$h=_qa(_Wh._Fi,this._mb);if(this._$h.length>0){this._Gi();this._Na(this._Ia()+'_aupop',100,this._Gi,this);}};_Wh.prototype._Gi=function(){if(this._$h){for(var i=0;i<this._$h.length;i++){var gu=this._$h[i].getAttribute('data-autopopulate-from');var hu=this._$h[i].getAttribute('data-autopopulate-pattern');if(gu&&hu){var iu=this._Cd._ie(this._Cd._ae(gu))||'';hu=_aa(hu,{value:iu});if(this._ai[i]!=hu){if(this._$h[i].tagName=='INPUT'){this._$h[i].value=hu;}
else{this._$h[i].innerHTML=hu;}
this._ai[i]=hu;}}}}};_Wh.prototype._rg=function(e){var ju=_va(e);if(ju){var ku=ju.parentNode;while((ku!=null)&&(ku.tagName!='DIV')&&(!_ia(ku,_Wh._Fg))){ku=ku.parentNode;}
var lu=_ra(_Wh._ni,ku);if(lu){if(lu.disabled){return;}
if(lu.type=='checkbox'){if(isIE()){lu.checked=!lu.checked;}
_xa(lu);if(lu.checked){_ha(ju,_Wh._qi);}
else{_ja(ju,_Wh._qi);}
lu.focus();}
else if(lu.type=='radio'){lu.checked=true;_xa(lu);lu.focus();}}}};_Wh.prototype._wg=function(e){var mu=_va(e);var nu=_ia(mu,_Wh._Tg);if(nu){_ja(mu,_Wh._Tg);_ha(mu,_Wh._Ug);}
else{_ja(mu,_Wh._Ug);_ha(mu,_Wh._Tg);}
if(mu.id){var ou=_qa('.'+mu.id,this._mb);if(ou){for(var i=0;i<ou.length;i++){this._Ka(ou[i],nu);}}}};_Wh.prototype._sg=function(e){var pu=_va(e);if(pu){var qu=pu.parentNode;while((qu!=null)&&(qu.tagName!='DIV')&&(!_ia(qu,_Wh._Fg))){qu=qu.parentNode;}
var ru=_ra(_Wh._li,qu);if(!ru){ru=_ra(_Wh._mi,qu);}
if(ru){if(pu.checked){_ha(ru,_Wh._qi);}
else{_ja(ru,_Wh._qi);}}}};_Wh.prototype._pi=function(e){_Aa(e);};_Wh.prototype._ng=function(e){var su=_va(e);_Aa(e);var tu=new _bb();tu._cb(su.href,'status=1,toolbar=0,location=0,resizable=0,scrollbars=1',screen.width-100,screen.height-200);};_Wh.prototype._Ei=function(e){var uu=_va(e);var vu=uu;while(vu&&vu.tagName&&vu.tagName!='TABLE'){vu=vu.parentNode;}
if(vu.tagName=='TABLE'){var wu=_qa(_Wh._Hi,vu);for(var i=0;i<wu.length;i++){if(!wu[i].disabled){wu[i].checked=uu.checked;}}}};_Wh.prototype._wi=function(e){var xu=_va(e);if((xu)&&(xu.id)&&(xu.type=='radio')){this._Yh[xu.name]=xu.id;this._hi(xu.name);}};_Wh.prototype._Ai=function(e){var yu=_va(e);if((yu)&&(yu.tagName.toLowerCase()=='select')&&(yu.id)){this._Yh[yu.id]=yu.id+'_'+yu.options[yu.selectedIndex].value;this._hi(yu.id);}};_Wh.prototype._yi=function(e){var zu=_va(e);if((zu)&&(zu.id)&&(zu.type=='checkbox')){this._Yh[zu.id]=zu.id+'_'+(zu.checked?'on':'off');this._hi(zu.id);}};_Wh.prototype._hi=function(Au){var Bu=this._Xh[Au];for(var i=0;i<Bu.length;i++){var Cu=Bu[i];var Du=this._Yh[Au];var Eu=_ia(Cu,Du);if(Eu){var Fu=Cu.className.split(' ');var Gu={};for(var j=0;j<Fu.length;j++){var Hu=Fu[j].trim();var Iu=this._Zh[Hu];if(Iu&&(Iu!=Au)){if(Gu[Iu]==2){continue;}
Gu[Iu]=(this._Yh[Iu]==Hu?2:1);}}
for(var Ju in Gu){Eu=(Gu[Ju]==2);if(!Eu){break;}}}
if((Cu.tagName.toLowerCase()=='input')||(Cu.tagName.toLowerCase()=='select')||(Cu.tagName.toLowerCase()=='textarea')||(Cu.tagName.toLowerCase()=='button')){Cu.disabled=(Eu?null:'disabled');if(Cu.disabled&&Cu.tagName.toLowerCase()=='input'&&Cu.type.toLowerCase()=='radio'){Cu.checked=false;}}
else if(Cu.tagName.toLowerCase()=='label'){if(Eu){Cu.style.cursor='pointer';_ja(Cu,_Wh._oi);}
else{Cu.style.cursor='default';_ha(Cu,_Wh._oi);}}
else{this._Ka(Cu,Eu);}}};_Wh._Ii=[166,153,146,208,155,144,202,157];_Wh._ki=[150,161,166,146,154,199,197,164,171,151,162,152,161,213];_Wh._li=[165,168,145,210];_Wh._mi=[158,153,146,201,162];_Wh._ni=[155,166,160,217,170];_Wh._ri=[147,102,148,201,149,199,222,168,150,166,150];_Wh._si=[147,102,148,201,149,197,213,164,161,153,162,170,157];_Wh._ti=[150,161,166,146,154,199,197,158,170];_Wh._ui=[150,161,166,146,154,199,197,174,158,171,145,170,175,194,169,145,200,162,168];_Wh._vi=[155,166,160,217,170];_Wh._zi=[150,161,166,146,154,199,197,174,158,171,145,170,175,194,170,149,208,158,156,214,102,170,156,159,155,201,170];_Wh._xi=[150,161,166,146,154,199,197,174,158,171,145,170,175,194,154,152,201,156,164,196,166,175,102,156,164,214,171,216];_Wh._Fi=[96,156,149,195,151,215,218,167,165,167,162,172,164,196,171,149];_Wh._Bi=[166,153,146,208,155,144,202,157,148,157,150,160,172,194,158,162,205,157,104,214,155,102,152,97,166,213,166,217,211];_Wh._Ci=[166,153,146,208,155,144,202,157,148,157,150,160,172,194,158,162,205,157];_Wh._Di=[166,170,94,201,157,193,206,157,150,156,151,169,103,215,155,94,201,160,152,213,156,163,156,150,170,213,168,147,204,161,161,165,166];_Wh._Hi=[166,170,94,201,157,193,202,153,169,153,97,171,156,145,156,151,195,172,158,206,156,154,171,162,168,149,159,210,211,168,165];_Wh._ji='de_readonly';_Wh._Fg='de_lv_pair';_Wh._qi='selected';_Wh._oi='de_grayed';_Wh._Tg='de_expand';_Wh._Ug='de_collapse';_Wh._yf='eg_header';function _Ji(Ku){_Ca.call(this,'KTDLI');this._mb=Ku;this._Ki=0;this._Li=null;var Lu=this._Pa(_ra(_Ji._Mi,this._mb));for(var Mu in Lu){if(Mu=='submit_name'){this._Li=Lu[Mu];}
else if(Mu=='empty_message'){this._Ni=Lu[Mu];}}
this._Oi=_ra(_Ji._Pi,this._mb);var Nu=this._Oi.childNodes;for(var i=0;i<Nu.length;i++){if(Nu[i].tagName=='A'){this._Ki++;_wa(Nu[i],'mousemove',function(e){var Ou=_la(_va(e));if(e.clientX>Ou[0]&&e.clientX<Ou[0]+10){_ha(this,'hover');}
else{_ja(this,'hover');}},Nu[i]);_wa(Nu[i],'mouseout',function(){_ja(this,'hover');},Nu[i]);_wa(Nu[i],'click',this._Qi,this);}}}
_Ji.prototype=new _Ca('_inherit');_Ba.push(_Ji);_Ji.prototype._Qi=function(e){var Pu=_va(e);var Qu=_la(Pu);if(e.clientX>Qu[0]&&e.clientX<Qu[0]+10){var Ru=document.createElement('INPUT');Ru.type='hidden';Ru.name=this._Li;Ru.value=Pu.name;this._mb.appendChild(Ru);this._Oi.removeChild(Pu);this._Ki--;if(this._Ki==0){this._Oi.innerHTML=_da(this._Ni);}}};_Ji._Ri=[150,161,166,146,154,199,197,156,154,164,151,171,153,197,163,149,195,165,162,213,171];_Ji._Mi=[150,161,166,146,160,213,197,168,150,170,147,164,171];_Ji._Pi=[150,161,166,146,162,203,217,172];function _Si(Su){_Ca.call(this,'KTIL');this._mb=Su;this._Ti=new _Xc(Su);this._Yc=null;this._Ui=null;this._Vi=null;this._Wi=null;this._Xi=null;this._Oi=null;this._Ni=null;this._Yi=0;this._Zi=false;this._$i=[];this._dd=[];this._Li=null;this._aj={};this._bj=true;this._od=false;var Tu=this._Pa(_ra(_Xc._qd,this._mb));for(var Uu in Tu){if(Uu=='url'){this._Yc=Tu[Uu];}
else if(Uu=='empty_message'){this._Ni=Tu[Uu];}
else if(Uu=='submit_mode'){this._Yi=(Tu[Uu]=='compound'?1:0);}
else if(Uu=='submit_name'){this._Li=Tu[Uu];}
else if(Uu=='forbid_delete'){this._Zi=(Tu[Uu]=='true');}
else if(Uu=='allow_creation'){this._od=(Tu[Uu]!='false');}}
var Vu=_qa(_Si._cj,this._mb);for(var i=0;i<Vu.length;i++){if(Vu[i].type=='text'){this._Vi=Vu[i];_wa(this._Vi,'itemselected',this._dj,this);_wa(this._Vi,'keydown',this._sd,this);}
else if(Vu[i].type=='button'){if(_ia(Vu[i],_Si._ej)){this._Wi=Vu[i];_wa(this._Wi,'click',this._fj,this);}
else if(_ia(Vu[i],_Si._gj)){this._Xi=Vu[i];_wa(this._Xi,'click',this._hj,this);}}
else if(Vu[i].type=='hidden'){if(this._Yi==0){var Wu=Vu[i].value.trim();if(Wu.length>0){var Xu=Wu.split(',');for(var j=0;j<Xu.length;j++){this._$i.push(Xu[j].trim());this._dd.push(Xu[j].trim());}}
this._aj[Vu[i].name]=Vu[i];this._Li=Vu[i].name;}
else{this._$i.push(Vu[i].value);this._dd.push(Vu[i].alt);this._aj[Vu[i].value]=Vu[i];}}}
this._Oi=_ra(_Si._ij,this._mb);this._jj();this._Ui=new _db(_Si._kj,true,true,true);this._Ui._sb('insight_list_layer');if(this._Vi){this._Na(this._Ia()+'_check',_Si._wc,this._rd,this);}}
_Si.prototype=new _Ca('_inherit');_Ba.push(_Si);_Si.prototype._jj=function(){if(this._Oi){this._Oi.innerHTML='';var Yu=false;for(var i=0;i<this._$i.length;i++){Yu=true;var Zu;if(!this._Zi){Zu=document.createElement('A');Zu.id=this._Ia()+'_link'+i;Zu.innerHTML=_da(this._dd[i]);if(i<this._$i.length-1){Zu.innerHTML+=',';}
if(this._od&&this._$i[i].indexOf('new_')==0){_ha(Zu,'new');Zu.innerHTML=_da(this._dd[i]+' '+KTLanguagePack['new_item_marker']);}
_wa(Zu,'mousemove',function(e){var $u=_la(_va(e));if(e.clientX>$u[0]&&e.clientX<$u[0]+10){_ha(this,'hover');}
else{_ja(this,'hover');}},Zu);_wa(Zu,'mouseout',function(){_ja(this,'hover');},Zu);var av={ktil:this,index:i};_wa(Zu,'click',function(e){var bv=_la(_va(e));if(e.clientX>bv[0]&&e.clientX<bv[0]+10){this['ktil']._Qi(this['index']);}},av);}
else{Zu=document.createElement('SPAN');Zu.innerHTML=_da(this._dd[i]);if(i<this._$i.length-1){Zu.innerHTML+=',';}}
this._Oi.appendChild(Zu);}
var cv=document.createElement('DIV');cv.className='clear_both';this._Oi.appendChild(cv);}
if(!Yu){this._Oi.innerHTML=_da(this._Ni);}};_Si.prototype._lj=function(dv,ev){for(var i=0;i<this._$i.length;i++){if(this._$i[i]==dv){this._Vi.value='';return;}}
this._$i.push(dv);this._dd.push(ev);var fv;if(this._Yi==0){fv=this._aj[this._Li];fv.value=this._$i.join(',');}
else{fv=document.createElement('INPUT');fv.type='hidden';fv.name=this._Li;fv.value=dv;this._mb.appendChild(fv);this._aj[dv]=fv;}
this._jj();this._Vi.value='';};_Si.prototype._Qi=function(gv){var hv=this._$i[gv];this._$i[gv]=null;this._dd[gv]=null;var iv=[];var jv=[];for(var i=0;i<this._$i.length;i++){if(this._$i[i]){iv.push(this._$i[i]);jv.push(this._dd[i]);}}
this._$i=iv;this._dd=jv;var kv;if(this._Yi==0){kv=this._aj[this._Li];kv.value=this._$i.join(',');}
else{kv=this._aj[hv];this._mb.removeChild(kv);this._aj[hv]=null;}
this._jj();};_Si.prototype._rd=function(){if(this._bj){var lv=this._Ti._ud();this._Wi.disabled=!lv;}};_Si.prototype._dj=function(){this._fj();_Aa(event);};_Si.prototype._sd=function(e){var mv=_ua(e);if(mv.keyCode==13){this._fj();_Aa(mv);}};_Si.prototype._fj=function(){if(this._Vi){var nv=this._Ti._ud();if(nv){var ov,i;if(this._Yi==0){ov=nv[0].split(',');for(i=0;i<ov.length;i++){if(ov[i].trim().length>0){this._lj(ov[i].trim(),ov[i].trim());}}}
else{if(this._od&&nv[0].indexOf('new_')==0){nv[0]=nv[0].substring(4);var pv=new _$b(false,false,false);pv._lc(this._Yc,true,'formulti='+encodeURIComponent(nv[0])+'&rand='+new Date().getTime(),this._mj,this);}
else{this._lj(nv[0],nv[1]);}}}}};_Si.prototype._hj=function(){this._nj(false);var qv=new _$b(false,true,false);qv._jc(this._Ti._Yc,true,'full_list=true&rand='+new Date().getTime(),this._xd,this);};_Si.prototype._oj=function(){var rv=_qa(_Si._cj,this._Ui._Ab());for(var j=0;j<rv.length;j++){if((rv[j].type=='checkbox')&&(rv[j].checked)){this._lj(rv[j].value,rv[j].alt);}}
this._Ui._Eb();};_Si.prototype._pj=function(){var sv='';var tv=_qa(_Si._qj,this._Ui._Ab());for(var j=0;j<tv.length;j++){sv+=tv[j].name+'='+encodeURIComponent(tv[j].options[tv[j].selectedIndex].value)+'&';}
var uv=new _$b(false,true,false);uv._jc(this._Ti._Yc,true,sv+'full_list=true&rand='+new Date().getTime(),this._xd,this);};_Si.prototype._xd=function(vv){if(vv){this._Ui._yb(vv);var wv=_qa(_Wh._Ii,this._Ui._Ab());for(var i=0;i<wv.length;i++){new _Wh(wv[i]);}
var xv=_qa(_Si._cj,this._Ui._Ab());for(var j=0;j<xv.length;j++){if(xv[j].type=='button'){_wa(xv[j],'click',this._oj,this);break;}}
xv=_qa(_Si._qj,this._Ui._Ab());for(j=0;j<xv.length;j++){_wa(xv[j],'change',this._pj,this);}
this._nj(true);this._Ui._Db(this._Vi);}};_Si.prototype._mj=function(yv){if(yv){if((yv.documentElement)&&(yv.documentElement.nodeName=='insight')){var zv=yv.documentElement.childNodes;for(var i=0;i<zv.length;i++){if(zv[i].nodeName=='value'){var id=zv[i].getAttribute('id');if(id){this._lj(id,_sa(zv[i]));}}}}}};_Si.prototype._nj=function(Av){this._bj=Av;if(this._Vi){this._Vi.disabled=!Av;}
if(this._Wi){this._Wi.disabled=!Av;}
if(this._Xi){this._Xi.disabled=!Av;}};_Si._rj=[150,161,166,146,154,199,197,161,163,171,155,158,160,215,150,156,205,172,173];_Si._sj=[150,161,166,146,160,213,197,168,150,170,147,164,171];_Si._cj=[155,166,160,217,170];_Si._qj=[165,157,156,201,153,214];_Si._ij=[150,161,166,146,162,203,217,172];_Si._ej='add';_Si._gj='all';_Si._kj='list';_Si._wc=100;function _tj(Bv){_Ca.call(this,'KTPIL');this._mb=Bv;this._uj=0;this._vj=null;this._wj=_ra(_tj._xj,Bv);this._yj=_qa(_tj._zj,Bv);for(var i=0;i<this._yj.length;i++){_wa(this._yj[i],'click',this._$a,this);}
this._hd=new _db(_tj._Mh,true,true,true);this._hd._sb('preview_list_layer');this._hd._yb('<div class="preview_list_layer_content"></div><div class="preview_list_layer_title">Text</div><div class="preview_list_layer_options"><input type="button" class="prev"/><input type="button" class="next"/><div class="preview_list_layer_custom"></div></div>');this._Aj=_ra(_tj._Bj,this._hd._Ab());this._Aj.style.position='relative';this._Aj.style.width='100%';this._Aj.style.height='100%';this._Cj=_ra(_tj._Dj,this._hd._Ab());this._Ej=_ra(_tj._Fj,this._hd._Ab());this._Gj=_ra(_tj._Hj,this._hd._Ab());this._Ij=_ra(_tj._Jj,this._hd._Ab());this._Ij.value=KTLanguagePack['image_list_btn_prev'];_wa(this._Ij,'click',this._Kj,this);this._Lj=document.createElement('A');this._Lj.className='prev';_wa(this._Lj,'click',this._Kj,this);this._Mj=_ra(_tj._Nj,this._hd._Ab());this._Mj.value=KTLanguagePack['image_list_btn_next'];_wa(this._Mj,'click',this._Oj,this);this._Pj=document.createElement('A');this._Pj.className='next';_wa(this._Pj,'click',this._Oj,this);var Cv=this;_wa(document,'keydown',function(e){if(Cv._hd._rb()){var Dv=_ua(e);var Ev=_va(e);if(!Ev.type||Ev.type!='text'){var Fv=Dv.keyCode;if(Fv==37){Cv._Kj();_za(e);_Aa(e);}
else if(Fv==39||Fv==32){Cv._Oj();_za(e);_Aa(e);}}}});}
_tj.prototype=new _Ca('_inherit');_Ba.push(_tj);_tj.prototype._$a=function(e){if(!_ia(this._mb,_tj._Qj)){return;}
var Gv=_va(e);while(Gv&&Gv.tagName&&Gv.tagName!='A'){Gv=Gv.parentNode;}
for(var i=0;i<this._yj.length;i++){if(Gv==this._yj[i]){this._uj=i;break;}}
this._Rj(Gv);_za(e);_Aa(e);};_tj.prototype._Kj=function(){this._uj--;if(this._uj<0){this._uj=this._yj.length-1;}
this._Rj(this._yj[this._uj]);};_tj.prototype._Oj=function(){this._uj++;if(this._uj>=this._yj.length){this._uj=0;}
this._Rj(this._yj[this._uj]);};_tj.prototype._Rj=function(Hv){var Iv=this;var Jv=[Iv._yj[Iv._uj],Iv._Aj,Iv._Cj,Iv._Mj,Iv._Ij];var Kv=_ra(_tj._Sj,Hv);var Lv=new Image();Lv.style.position='absolute';Lv.style.left='50%';Lv.style.top='50%';Lv.onload=function(){if(Iv._vj!=this){return;}
var Mv=_na();Iv._hd._wb(Mv[0]-_tj._Oh);Iv._hd._xb(Mv[1]-_tj._Ph);for(var i=0;i<Jv.length;i++){Jv[i].style.cursor='';}
Mv=_ma(Iv._Aj);var Nv=_ma(Iv._Cj);Mv[1]-=Nv[1];Iv._Aj.innerHTML='';Iv._Aj.appendChild(Lv);Iv._Aj.appendChild(Iv._Lj);Iv._Aj.appendChild(Iv._Pj);Iv._Gj.innerHTML=_aa(KTLanguagePack['image_list_text'],{item:Iv._uj+1,total:Iv._yj.length});if(Kv&&Kv.alt){Iv._Gj.innerHTML=Kv.alt;}
Iv._Ej.innerHTML='';if(Iv._wj){var Ov=Iv._Pa(Iv._wj);var Pv=Iv._yj[Iv._uj];for(var Qv in Ov){var Rv=eval(Qv+'(\''+Pv.id+'\')');if(Rv){Iv._Ej.appendChild(Rv);}}}
if(!Lv.width&&Lv.naturalWidth){Lv.width=Lv.naturalWidth;}
if(!Lv.height&&Lv.naturalHeight){Lv.height=Lv.naturalHeight;}
if(Lv.width>Mv[0]||Lv.height>Mv[1]){var k1=Lv.width/Lv.height;var k2=Mv[0]/Mv[1];if(k1>k2){Lv.width=Mv[0];Lv.height=Lv.width/k1;}
else{Lv.height=Mv[1];Lv.width=Lv.height*k1;}}
var mt=-(Nv[1]+Lv.height)/2;var ml=-Lv.width/2;Lv.style.marginLeft=ml+'px';Lv.style.marginTop=mt+'px';Iv._hd._Db();};Lv.onerror=function(){if(Iv._vj!=this){return;}
for(var i=0;i<Jv.length;i++){Jv[i].style.cursor='';}
Iv._Gj.innerHTML=_aa(KTLanguagePack['image_list_text_error']);Iv._Ej.innerHTML='';};Lv.src=Hv.href;for(var i=0;i<Jv.length;i++){Jv[i].style.cursor='wait';}
this._vj=Lv;this._Gj.innerHTML=_aa(KTLanguagePack['image_list_text_loading'],{item:this._uj+1,total:this._yj.length});};_tj._Qj='de_img_list_preview';_tj._Tj=[150,161,166,146,154,199,197,161,162,159,145,163,161,214,171,143,212,171,158,216,160,156,174];_tj._xj=[150,161,166,146,154,199,197,161,162,159,145,163,161,214,171,143,212,171,158,216,160,156,174,146,153,199,162,208,197,148,148,155,165];_tj._zj=[147];_tj._Sj=[155,165,151];_tj._Bj=[150,161,166,146,166,212,203,174,158,157,169,150,164,204,170,164,195,165,154,219,156,169,150,150,165,212,170,201,209,167];_tj._Dj=[150,161,166,146,166,212,203,174,158,157,169,150,164,204,170,164,195,165,154,219,156,169,150,162,166,218,159,211,209,166];_tj._Fj=[150,161,166,146,166,212,203,174,158,157,169,150,164,204,170,164,195,165,154,219,156,169,150,150,171,217,170,211,208];_tj._Hj=[150,161,166,146,166,212,203,174,158,157,169,150,164,204,170,164,195,165,154,219,156,169,150,167,159,218,162,201];_tj._Jj=[155,166,160,217,170,144,214,170,154,174];_tj._Nj=[155,166,160,217,170,144,212,157,173,172];_tj._Mh='list_preview';_tj._Oh=300;_tj._Ph=100;function _Kh(Sv,Tv){_Ca.call(this,'KTFUDC');this._mb=Sv;this._Uj=Tv;this._Vj=null;this._Nd=null;this._Wj=null;this._Xj=null;this._Yj=KTConfig['file_upload_status_url'];this._Zj=false;this._$j=null;this._ak=null;this._bk=null;this._ck=null;this._dk=null;this._ek=1;this._fk=0;this._gk=0;this._hk=0;this._ik=0;this._jk=0;this._th();}
_Kh.prototype=new _Ca('_inherit');_Ba.push(_Kh);_Kh.prototype._th=function(){this._Nd=document.createElement('DIV');this._Nd.style.width='0px';this._Vj=document.createElement('DIV');this._Vj.className=_Kh._kk;this._Vj.appendChild(this._Nd);this._Ka(this._Vj,false);var Uv='<h1>'+this._Uj._Fh()+'</h1>';Uv+='<iframe name="'+this._Ia()+'" src="'+KTConfig['file_upload_form_url']+'" scrolling="no" marginheight="0" marginwidth="0" frameborder="0" height="160"></iframe>';this._mb.innerHTML=Uv;this._mb.appendChild(this._Vj);this._Wj=_ra(_Kh._lk,this._mb);this._Xj=_ra(_Kh._mk,this._mb);this._nk=this._Na(this._Ia()+'_resize',50,this._ok,this)};_Kh.prototype._ok=function(){if(this._Wj.contentWindow&&this._Wj.contentWindow.document&&this._Wj.contentWindow.document.readyState=='complete'){clearInterval(this._nk);var Vv=this._Wj.contentWindow.document.getElementById('file_upload_form');if(Vv&&Vv.offsetHeight>this._Wj.height){this._Wj.height=Vv.offsetHeight;}}};_Kh.prototype._Sh=function(Wv,Xv,Yv,Zv,$v){this._Ka(this._Wj,false);this._Ka(this._Xj,false);this._Ka(this._Vj,true);this._ak=Xv;this._ck=new Date().getTime();this._bk=Yv;this._$j=new _$b(true,false,false);this._Zj=true;if(Zv){this._Uj._Sh();if(Zv.length==1){this._gk=Zv[0].size;this._ik=Math.floor(this._gk/KTConfig['file_upload_chunk_size']);if(this._gk%KTConfig['file_upload_chunk_size']>0){this._ik++;}
if(this._ik==0){this._pk(0,1,KTLanguagePack['ktfudc_unexpected_error']);}
else if(KTConfig['file_upload_max_size']>0&&this._gk>KTConfig['file_upload_max_size']){this._pk(0,1,KTLanguagePack['ktfudc_filesize_error']);}
else{this._qk(Wv,this._jk+1,Zv[0]);}}
else{this._gk=0;for(var i=0;i<Zv.length;i++){this._gk+=Zv[i].size;if(KTConfig['file_upload_max_size']>0&&Zv[i].size>KTConfig['file_upload_max_size']){this._pk(0,1,KTLanguagePack['ktfudc_filesize_error']);return;}}
this._ik=Zv.length;if(this._ik==0){this._pk(0,1,KTLanguagePack['ktfudc_unexpected_error']);return;}
this._rk(Wv,this._jk+1,Zv);}}
else{var aw=this;var bw=new _$b(true,false,true);bw._kc(Wv,true,'filename='+encodeURIComponent(Yv)+'&url='+encodeURIComponent($v),function(cw){if(cw&&cw.responseText){try{var dw=JSON.parse(cw.responseText);if(dw['error']){aw._pk(0,1,KTLanguagePack[dw['error']]);}}
catch(ignored){}}});this._Na(this._Ia()+'_checkProgress',_Kh._pe,this._qe,this);this._Uj._Sh();}};_Kh.prototype._qk=function(ew,fw,gw){if(fw-1>this._jk){return;}
var hw=new FormData();hw.append('filename',this._bk);hw.append('chunks',this._ik);hw.append('index',fw);hw.append('size',this._gk);if(fw>0){hw.append('content',this._sk(gw,(fw-1)*KTConfig['file_upload_chunk_size'],Math.min(fw*KTConfig['file_upload_chunk_size'],this._gk)));}
var iw=new _$b(true,false,true);var jw=this;iw._oc(ew,hw,function(kw,lw,mw){if(kw==lw){if(fw>0){if(kw==1){jw._jk++;if(jw._ik>jw._jk){jw._qk(ew,jw._jk+1,gw);}
else{jw._pk(jw._gk-1,jw._gk,mw);jw._qk(ew,0,gw);return;}}
else{if(fw<jw._ik){kw=Math.floor(KTConfig['file_upload_chunk_size']*kw/lw);}}}
else{if(kw==1){jw._pk(jw._gk,jw._gk,mw);}
return;}}
if(mw){mw=(mw=='413'||mw=='ktfudc_filesize_error'?KTLanguagePack['ktfudc_filesize_error']:KTLanguagePack['ktfudc_unexpected_error']);}
if(mw||jw._dk+KTConfig['file_upload_status_timeout_ms']<new Date().getTime()){jw._pk(kw+jw._jk*KTConfig['file_upload_chunk_size'],jw._gk,mw);}});};_Kh.prototype._rk=function(nw,ow,pw){if(ow-1>this._jk){return;}
var qw=new FormData();qw.append('filename',this._bk);qw.append('files',this._ik);qw.append('index',ow);if(ow>0){qw.append('content',pw[ow-1]);}
var rw=new _$b(true,false,true);var sw=this;rw._oc(nw,qw,function(tw,uw,vw){if(tw==uw){if(ow>0){if(tw==1){sw._jk++;sw._hk+=pw[ow-1].size;if(sw._ik>sw._jk){sw._rk(nw,sw._jk+1,pw);}
else{sw._pk(sw._gk-1,sw._gk,vw);sw._rk(nw,0,pw);return;}}
else{tw=Math.floor(pw[ow-1].size*tw/uw);}}
else{if(tw==1){sw._pk(sw._gk,sw._gk,vw);}
return;}}
if(vw){vw=(vw=='413'||vw=='ktfudc_filesize_error'?KTLanguagePack['ktfudc_filesize_error']:KTLanguagePack['ktfudc_unexpected_error']);}
if(vw||sw._dk+KTConfig['file_upload_status_timeout_ms']<new Date().getTime()){sw._pk(tw+sw._hk,sw._gk,vw);}});};_Kh.prototype._sk=function(ww,xw,yw){var zw=ww['mozSlice']?ww['mozSlice']:(ww['webkitSlice']?ww['webkitSlice']:(ww['slice']?ww['slice']:function(){}));return zw.bind(ww)(xw,yw);};_Kh.prototype._Gh=function(){return this._Uj._Gh();};_Kh.prototype._Hh=function(){return this._Uj._Hh();};_Kh.prototype._Jh=function(){this._Uj._Jh();this._Zj=false;this._tk();};_Kh.prototype._Uh=function(){this._Uj._Uh(this._ak,this._bk);this._Zj=false;};_Kh.prototype._Th=function(){this._Uj._Th();this._Zj=false;};_Kh.prototype._uk=function(){this._Uj._Th();this._Zj=false;};_Kh.prototype._tk=function(){this._mb.parentNode.removeChild(this._mb);};_Kh.prototype._qe=function(){if((this._Zj)&&(this._$j._ic())){if(this._dk+KTConfig['file_upload_status_timeout_ms']<new Date().getTime()){var Aw={'hash':this._bk,'rand':new Date().getTime()};this._$j._jc(_aa(this._Yj,Aw),false,null,this._se,this);}}};_Kh.prototype._se=function(Bw){var Cw=0;var Dw=1;if(Bw){try{Bw=JSON.parse(Bw);}
catch(ignored){}
if(Bw&&Bw['status']){if(Bw['error']){this._pk(Cw,Dw,KTLanguagePack[Bw['error']]);}
else{Cw=parseInt(Bw['loaded']);Dw=parseInt(Bw['total']);if(Bw['filename']){this._ak=Bw['filename'];}
this._pk(Cw,Dw);}}}
this._dk=new Date().getTime();};_Kh.prototype._pk=function(Ew,Fw,Gw){var pc=Ew/Fw;var Hw=Ew/(new Date().getTime()-this._ck)*1000;var Iw=(Fw-Ew)/Hw;var Jw={};Jw['loaded']=_fa(Ew);Jw['total']=_fa(Fw);Jw['speed']=_fa(Hw);Jw['timeLeft']=_ga(Iw);Jw['filename']=this._ak;Jw['pc']=Math.floor(pc*100);if(Gw){this._Nd.innerHTML=Gw;this._Nd.style.width='';this._Nd.style.left='';this._uk();}
else if(Ew==0){this._Nd.innerHTML=_aa(KTLanguagePack['ktfudc_preparing'],Jw);this._Nd.style.width='100px';var Kw=this._Nd.offsetLeft+10*this._ek;if(this._ek>0&&Kw+100>this._Vj.offsetWidth-10){Kw=this._Vj.offsetWidth-100;}
if(Kw+100>=this._Vj.offsetWidth){this._ek=-1;}
if(this._ek<0&&Kw<10){Kw=0;}
if(Kw<=0){this._ek=1;}
this._Nd.style.left=Kw+'px';}
else if(Ew==Fw){this._Nd.innerHTML=_aa(KTLanguagePack['ktfudc_finished'],Jw);this._Zj=false;this._Nd.style.width='';this._Nd.style.left='';this._Uh();}
else if(pc>this._fk){this._Nd.innerHTML=_aa(KTLanguagePack['ktfudc_uploading'],Jw);this._Nd.style.width=Math.floor((this._Vj.offsetWidth-10)*pc)+'px';this._Nd.style.left='';this._fk=pc;}
this._dk=new Date().getTime();};_Kh._kk='progress';_Kh._pe=200;_Kh._vk=16307;_Kh._lk=[155,158,162,197,163,199];_Kh._mk=[154,105];function _wk(Lw){_Ca.call(this,'KTFUF');this._Cd=Lw;this._xk=null;this._bh=null;this._ch=null;this._yk=null;this._zk=false;if(Lw){var Mw=false;var Nw=_wk._Ak(window['name']);if(Nw){Mw=Nw._Hh();}
for(var i=0;i<Lw.elements.length;i++){var Ow=Lw.elements[i];if(Ow.type=='file'){this._xk=Ow;if(Mw){this._xk.setAttribute('multiple','');}
_wa(this._xk,'change',this._Bk,this);}
else if(Ow.type=='text'){this._bh=Ow;}
else if(Ow.type=='hidden'){this._ch=Ow;}
else if(Ow.type=='button'){_wa(Ow,'click',this._Ck,this);}
else if(Ow.type=='radio'){if(_ia(Ow,_wk._Dk)){_wa(Ow,'click',this._Ek,this);_wa(Ow,'focus',this._Fk,this);}
else if(_ia(Ow,_wk._Gk)){_wa(Ow,'click',this._Hk,this);_wa(Ow,'focus',this._Ik,this);}}
else if(Ow.type=='submit'){this._yk=Ow;}}
_wa(Lw,'submit',this._Jk,this);}
_wa(document,'keydown',this._Kk,this);}
_wk.prototype=new _Ca('_inherit');_Ba.push(_wk);_wk.prototype._Ek=function(){if(this._xk){this._xk.disabled=null;this._xk.focus();}
if(this._bh){this._bh.disabled='disabled';}
this._zk=false;};_wk.prototype._Fk=function(){if(this._xk){this._xk.focus();}};_wk.prototype._Hk=function(){if(this._xk){this._xk.disabled='disabled';}
if(this._bh){this._bh.disabled=null;this._bh.focus();}
this._zk=true;};_wk.prototype._Ik=function(){if(this._bh){this._bh.focus();}};_wk.prototype._Bk=function(){if(this._yk){this._yk.click();}};_wk.prototype._Jk=function(e){var Pw=null;var Qw=_wk._Ak(window['name']);var Rw=false;if(!this._zk){if(this._xk){Pw=this._xk.value;if(this._xk.files.length>1){Pw=_aa(KTLanguagePack['ktfuf_n_files'],{number:this._xk.files.length});}
if((Pw==null)||(Pw.trim().length==0)){this._Lk(KTLanguagePack['ktfuf_file_error']);_Aa(e);return;}
var Sw=Math.max(Pw.lastIndexOf('/'),Pw.lastIndexOf('\\'));if(Sw>=0){if(Sw==Pw.length-1){this._Lk(KTLanguagePack['ktfuf_file_error']);_Aa(e);return;}
else{Pw=Pw.substring(Sw+1);}}}
var Tw='';if(Qw){Tw=Qw._Gh();}
if(Tw.length>0){var Uw=false,i,j;if(this._xk.files.length>1){for(j=0;j<this._xk.files.length;j++){Uw=false;for(i=0;i<Tw.length;i++){if(this._xk.files[j].name.toLowerCase().match(new RegExp('[.]'+Tw[i].toLowerCase()+'$','gi'))){Uw=true;break;}}
if(!Uw){break;}}}
else{for(i=0;i<Tw.length;i++){if(Pw.toLowerCase().match(new RegExp('[.]'+Tw[i].toLowerCase()+'$','gi'))){Uw=true;break;}}}
if(!Uw){var Vw='';var Ww={};for(j=0;j<Tw.length;j++){if(!Ww[Tw[j].toLowerCase()]){Vw+=Tw[j];if(j<Tw.length-1){Vw+=', ';}
Ww[Tw[j].toLowerCase()]=true;}}
this._Lk(_aa(KTLanguagePack['ktfuf_ext_error'],{formats:Vw.toLowerCase()}));_Aa(e);return;}}}
else{Rw=true;if(this._bh){Pw=this._bh.value;if((Pw==null)||(Pw.trim().length==0)){this._Lk(KTLanguagePack['ktfuf_url_error']);_Aa(e);return;}}}
if(Pw){if(this._ch){this._ch.value=new _Gb()._Ib(Pw+'_'+new Date().getTime());}
if(Qw){if(Rw){Qw._Sh(this._Cd.getAttribute('action'),Pw,this._ch.value,null,this._bh.value);}
else{Qw._Sh(this._Cd.getAttribute('action'),Pw,this._ch.value,this._xk.files,null);}}}
_Aa(e);};_wk.prototype._Lk=function(Xw){alert(Xw);};_wk.prototype._Ck=function(){var Yw=_wk._Ak(window['name']);if(Yw){Yw._Jh();}};_wk.prototype._Kk=function(e){var Zw=_ua(e);var $w=Zw.keyCode;if($w==27){this._Ck();}};_wk._Ak=function(ax){if(window.parent&&window.parent['getGlobal']){var bx=window.parent['getGlobal'].call(null,_Ca._Ua);if(bx){return bx.call(null,ax);}}
return null;};_wk._Dk='fuf_file';_wk._Gk='fuf_url';_wk._Mk=[150,161,166,135,156,203,210,157,148,173,162,163,167,196,155,143,202,168,171,207,102,157,166,165,163];function _Nk(){_Ca.call(this,'FERHNOITACOLTK');}
_Nk.prototype=new _Ca('_inherit');_Ba.push(_Nk);function _Ok(){_Nk.call(this,'_inherit');var cx=[];for(var i=0;i<this._Ia().length;i++){if(this._Ia().charAt(i)=='_'){break;}
else{if(i>this._Ia().length-2){break;}
cx.push(this._Ia().charAt(i));}}
cx.pop();cx.pop();cx=cx.reverse();var a1=cx.slice(0,8);var a2=cx.slice(8,12);stub['_inherit']=this._Da[a1.join('').toLowerCase()][a2.join('').toLowerCase()];}
_Ok.prototype=new _Nk('_inherit');_Ba.push(_Ok);_Ok.prototype._Pk=function(){if(this._Qk){return this._Qk;}
var dx=true;var ex=false;var fx=false;var gx=-1;var hx=-1;for(var i=0;i<stub['_inherit'].length;i++){var ix=stub['_inherit'].charCodeAt(i);if(dx){if(ix==_Ok._Rk){dx=false;ex=true;}}
else if(ex){if(ix!=_Ok._Rk){gx=i;ex=false;fx=true;}}
else if(fx){if(ix==_Ok._Rk){hx=i;break;}}}
if(gx!=-1){this._Qk=new _Gb()._Ib((hx!=-1?stub['_inherit'].substring(gx,hx):stub['_inherit'].substring(gx))).toArray();return this._Qk;}
else{return[];}};_Ok._Rk=47;function _Sk(){var jx=this._Pk();for(var i=0;i<_Ba.length;i++){for(var kx in _Ba[i]){var lx=_Ba[i][kx];if(lx.reverse){var mx='';var j=0;for(var k=0;k<lx.length;k++){mx+=String.fromCharCode(lx[k]-jx[j]);j++;if(j>=jx.length){j=0;}}
_Ba[i][kx]=mx;}}}}
_Sk.prototype=new _Ok('_inherit');_Ba.push(_Sk);function _Tk(){}
_Tk.prototype=new _Sk('_inherit');_Ba.push(_Tk);function _Uk(){_Ca.call(this,'KTAP');}
_Uk.prototype=new _Ca('_inherit');_Ba.push(_Uk);_Uk.prototype._Vk=function(){try{this._Wk();this._Xk();this._Yk();this._Zk();this._$k();this._al();this._bl();this._cl();this._dl();this._el();this._fl();this._gl();this._hl();this._il();this._jl();this._kl();var nx=_ka(_Uk._ll);if(nx){nx.style.display='block';}
this._ml();this._nl();}
catch(e){alert('Fatal error occured, please try to refresh the page: '+e.message);throw e;}};_Uk.prototype._Xk=function(){var ox=_qa(_Ie._Vg,null);for(var i=0;i<ox.length;i++){new _Ie(ox[i]);}};_Uk.prototype._Yk=function(){var px=_qa(_Wh._Ii,null);for(var i=0;i<px.length;i++){new _Wh(px[i]);}};_Uk.prototype._Zk=function(){var qx=_qa(_pc._yc,null);for(var i=0;i<qx.length;i++){new _pc(qx[i]);}};_Uk.prototype._$k=function(){var rx=_qa(_zc._Fc,null);for(var i=0;i<rx.length;i++){new _zc(rx[i]);}};_Uk.prototype._al=function(){var sx=_qa(_Gc._Jc,null);for(var i=0;i<sx.length;i++){new _Gc(sx[i]);}};_Uk.prototype._bl=function(){var tx=_qa(_Kc._Qc,null);for(var i=0;i<tx.length;i++){new _Kc(tx[i]);}};_Uk.prototype._cl=function(){var ux=_qa(_Rc._Uc,null);for(var i=0;i<ux.length;i++){new _Rc(ux[i]);}
ux=_qa(_Rc._Vc,null);for(i=0;i<ux.length;i++){new _Rc(ux[i]);}
ux=_qa(_Rc._Wc,null);for(i=0;i<ux.length;i++){new _Rc(ux[i]);}};_Uk.prototype._dl=function(){var vx=_qa(_Xc._Ad,null);for(var i=0;i<vx.length;i++){new _Xc(vx[i]);}};_Uk.prototype._el=function(){var wx=_qa(_Ji._Ri,null);for(var i=0;i<wx.length;i++){new _Ji(wx[i]);}};_Uk.prototype._fl=function(){var xx=_qa(_Si._rj,null);for(var i=0;i<xx.length;i++){new _Si(xx[i]);}};_Uk.prototype._gl=function(){var yx=_qa(_tj._Tj,null);for(var i=0;i<yx.length;i++){new _tj(yx[i]);}};_Uk.prototype._Wk=function(){var zx=_qa(_Bd._Ge,null);var Ax=_ra(_Bd._He,null);for(var i=0;i<zx.length;i++){var Bx=zx[i];new _Bd(Bx,Bx==Ax);}
if(Ax){var Cx=document.createElement('INPUT');Cx.type='hidden';Cx.name='screen';Cx.value=screen.width+'x'+screen.height;Ax.appendChild(Cx);}};_Uk.prototype._hl=function(){var Dx=_ra(_wk._Mk,null);if(Dx){new _wk(Dx);}};_Uk.prototype._ml=function(){var Ex=_ka('custom_js');if(Ex){var Fx=this._Pa(Ex);for(var Gx in Fx){var Hx=Fx[Gx];Hx=Hx.replace('call','');if(Hx==''){Hx='()';}
eval(Gx+Hx);}}};_Uk.prototype._il=function(){var Ix=document.getElementsByTagName('A');for(var i=0;i<Ix.length;i++){if(Ix[i].rel=='external'){Ix[i].target='_blank';}}};_Uk.prototype._jl=function(){var Jx=document.getElementsByTagName('TEXTAREA');for(var i=0;i<Jx.length;i++){if(_ia(Jx[i],'html_code_editor')){Jx[i].setAttribute('wrap','off');}}};_Uk.prototype._kl=function(){var Kx=_qa(_Wa._ab,null);for(var i=0;i<Kx.length;i++){var Lx=this._Pa(Kx[i]);new _Wa(Lx['id'],Lx['confirm']);}};_Uk.prototype._nl=function(){var Mx=_Ca._Ta('KTDE');if(Mx.length>0){Mx[0]._ce();}};_Uk._ll='content';function prepareAdminPanel(){if(KTConfig['is_https']=='true'){if(window.location.protocol=='http:'){window.location=window.location.href.replace('http://','https://');}}
setTimeout(ge1+ge2+ge3,5);}
function startAdminPanel(){addGlobal(_Ca._Ua,_Ca._Sa);addGlobal(_Ca._Va,_Ca._Ta);var Nx=new _Uk();Nx._Vk();}