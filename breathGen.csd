<Cabbage> bounds(0, 0, 0, 0)
form caption("Breath Generator") size(870, 600), guiMode("queue"), pluginId("def1"), colour("black")
keyboard bounds(10, 490, 850, 95)

label bounds(0, 10, 870, 50) channel("label10001") text("Breath Generator") fontColour("white")


groupbox bounds(10, 70, 340, 130) channel("groupbox10002") text("Amp Envelope") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){
rslider bounds(20, 30, 60, 80) channel("atk") range(0, 5, 0.2, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Attack") textColour("white")
rslider bounds(100, 30, 60, 80) channel("sus") range(0, 5, 0, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Sustain") textColour("white")
rslider bounds(260, 30, 60, 80) channel("rel") range(0, 3, 0.15, 1, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Release") textColour("white")
rslider bounds(180, 30, 60, 80) channel("level") range(0, 1, 0.8, 1, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Sustain") textColour("white")
}

groupbox bounds(355, 70, 340, 130) channel("groupbox10003") text("Filter Envelope") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){
rslider bounds(20, 30, 60, 80) channel("fatk") range(0.01, 5, 0.1, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Attack") textColour("white")
rslider bounds(100, 30, 60, 80) channel("frel") range(0.01, 5, 5, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Release") textColour("white")
rslider bounds(180, 30, 60, 80) channel("startFreq") range(20, 15000, 3000, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("Start Freq") textColour("white")
rslider bounds(260, 30, 60, 80) channel("endFreq") range(20, 15000, 11000, 0.5, 0.001) trackerColour(255, 0, 230) outlineColour("white") text("End Freq") textColour("white")
}

// formants
groupbox bounds(10, 220, 850, 250) channel("groupbox10004") text("Formants") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){
    groupbox bounds(10, 30, 130, 210) channel("groupbox10005") text("Formant 1") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f1.freq") range(20, 22000, 1300, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f1.bw") range(1, 5000, 200, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f1.gain") range(-90, 6, -2, 1, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
    groupbox bounds(150, 30, 130, 210) channel("groupbox10006") text("Formant 2") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f2.freq") range(20, 22000, 3200, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f2.bw") range(1, 5000, 200, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f2.gain") range(-90, 6, 0, 0.5, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
    groupbox bounds(290, 30, 130, 210) channel("groupbox10007") text("Formant 3") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f3.freq") range(20, 22000, 7300, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f3.bw") range(1, 5000, 1000, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f3.gain") range(-90, 6, -15, 0.5, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
    groupbox bounds(430, 30, 130, 210) channel("groupbox10008") text("Formant 4") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f4.freq") range(20, 22000, 11000, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f4.bw") range(1, 5000, 500, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f4.gain") range(-90, 6, -26, 0.5, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
    groupbox bounds(570, 30, 130, 210) channel("groupbox10009") text("Formant 5") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f5.freq") range(20, 22000, 14000, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f5.bw") range(1, 5000, 200, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f5.gain") range(-90, 6, -18, 0.5, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
    groupbox bounds(710, 30, 130, 210) channel("groupbox1001") text("Formant 6") fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){ 
        vslider bounds(0, 25, 50, 170) channel("f6.freq") range(20, 22000, 17000, 0.5, 0.001) text("Freq") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(40, 25, 50, 170) channel("f6.bw") range(1, 5000, 110, 0.5, 0.001) text("BW") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
        vslider bounds(80, 25, 50, 170) channel("f6.gain") range(-90, 6, -28, 0.5, 0.001) text("Gain") textColour("white") outlineColour("white") trackerColour(255, 0, 230)
    }
}
// Presets
groupbox bounds(700, 70, 160, 130) channel("presetGB") text("Preset")fontColour(255, 255, 255, 255) outlineColour(255, 255, 255, 255) colour(26, 26, 26, 255){
    filebutton     channel("save") bounds(7, 80, 70, 30) text("Save") mode("named preset"), populate("*.snaps")
    filebutton     channel("remove") bounds(83, 80, 70, 30) text("Remove") mode("remove preset"), populate("*.snaps")
    combobox     channel("preset") bounds(5, 40, 150, 30) populate("*.snaps")
}

</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0 -o "test.wav"//--midi-key-cps=4 --midi-velocity-amp=5 
</CsOptions>
<CsInstruments>
; Initialize the global variables. 
ksmps = 32
nchnls = 2
0dbfs = 1

// global variables
// amp envelope
gkatk init 0
gkrel init 0
gksus init 0
gklevel init 0

// filter envelope
gkfatk init 0
gkfrel init 0
gkstartFreq init 0  
gkendFreq init 0

// formants
gkf1freq init 0
gkf1bw init 0 
gkf1gain init 0 

gkf2freq init 0
gkf2bw init 0 
gkf2gain init 0

gkf3freq init 0
gkf3bw init 0 
gkf3gain init 0

gkf4freq init 0
gkf4bw init 0 
gkf4gain init 0  

gkf5freq init 0
gkf5bw init 0 
gkf5gain init 0 

gkf6freq init 0
gkf6bw init 0 
gkf6gain init 0 

// schedules actual sound generating instrument
// avoids a short midi note cutting off breath
instr 1
schedule(100, 0, 8)
endin

// formant based breath synth
instr 100
// amp envelope
iatk = i(gkatk)
irel = i(gkrel)
isus = i(gksus)
ilevel = i(gklevel)

// filter envelope
ifatk = i(gkfatk)
ifrel = i(gkfrel)
istartFreq = i(gkstartFreq)
iendFreq = i(gkendFreq)

kamp linseg 0, iatk, ilevel, isus, ilevel, irel, 0 // amp

// WHITE NOISE
asig noise kamp, 0
asig1 butterhp asig, 110
asig2 = asig1//zdf_ladder asig1, 44100, 1

// custom formant table
// formant freq
kcf1 = gkf1freq
kcf2 = gkf2freq
kcf3 = gkf3freq
kcf4 = gkf4freq
kcf5 = gkf5freq
kcf6 = gkf6freq

// bandwidth
kbw1 = gkf1bw
kbw2 = gkf2bw
kbw3 = gkf3bw
kbw4 = gkf4bw
kbw5 = gkf5bw
kbw6 = gkf6bw

// formant levels
ka1 = gkf1gain
ka2 = gkf2gain
ka3 = gkf3gain
ka4 = gkf4gain
ka5 = gkf5gain
ka6 = gkf6gain

/* FEMALE FORMANT TABLE
// formant freq
kcf1 = 1600
kcf2 = 3100
kcf3 = 3950
kcf4 = 5344
kcf5 = 8530
kcf6 = 13400

// bandwidth
kbw1 = 200
kbw2 = 300
kbw3 = 200
kbw4 = 500
kbw5 = 1000
kbw6 = 150

// formant levels
ka1 = 0
ka2 = -6
ka3 = -7
ka4 = -8
ka5 = -6
ka6 = -15*/


// generate resonance based on formant table
af1 reson asig2, kcf1, kbw1, 1  
af2 reson asig2, kcf2, kbw2, 1
af3 reson asig2, kcf3, kbw3, 1
af4 reson asig2, kcf4, kbw4, 1
af5 reson asig2, kcf5, kbw5, 1
af6 reson asig2, kcf6, kbw6, 1

// combine all formants
amix = af1 + af2*ampdb(ka2) + af3*ampdb(ka3) + af4*ampdb(ka4) + af5*ampdb(ka5) + af6*ampdb(ka6)  

// filter
kfilt = linseg:k(istartFreq, ifatk, iendFreq, ifrel, istartFreq)
amix butterlp amix, kfilt

   outs amix, amix
endin


// channel input
instr 2
gkatk = chnget:k("atk")
gkrel = chnget:k("rel")
gksus = chnget:k("sus")
gklevel = chnget:k("level")

gkfatk = chnget:k("fatk")
gkfrel = chnget:k("frel")
gkstartFreq = chnget:k("startFreq") 
gkendFreq = chnget:k("endFreq")

gkf1freq = chnget:k("f1.freq")
gkf1bw = chnget:k("f1.bw")
gkf1gain= chnget:k("f1.gain")

gkf2freq = chnget:k("f2.freq")
gkf2bw = chnget:k("f2.bw")
gkf2gain= chnget:k("f2.gain")

gkf3freq = chnget:k("f3.freq")
gkf3bw = chnget:k("f3.bw")
gkf3gain= chnget:k("f3.gain")

gkf4freq = chnget:k("f4.freq")
gkf4bw = chnget:k("f4.bw")
gkf4gain= chnget:k("f4.gain")

gkf5freq = chnget:k("f5.freq")
gkf5bw = chnget:k("f5.bw")
gkf5gain= chnget:k("f5.gain")

gkf6freq = chnget:k("f6.freq")
gkf6bw = chnget:k("f6.bw")
gkf6gain= chnget:k("f6.gain")
endin
alwayson(2)

</CsInstruments>
<CsScore>
;causes Csound to run for about 7000 years...
f0 z
</CsScore>
</CsoundSynthesizer>
