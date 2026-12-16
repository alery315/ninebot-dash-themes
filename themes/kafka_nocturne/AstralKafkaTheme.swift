// @ninebot-theme
// id: kafka_nocturne
// name: 卡芙卡 · 夜行列车
// author: Trailblazer
// entry: drawAstralKafkaTheme
// reactive: true
// navigation: true
// mapBackdrop: true
// usesGear: true
// continuousDynamic: true
// Non-commercial fan theme for the 848 x 480 Ninebot display.
// All trip data is supplied by the host. No network calls or vehicle commands.

private let railPalette = DashThemePalette(
    isDark: true, bgPrimary: rgba(11.0, 9.0, 23.0),
    surfaceFill: rgba(14.0, 23.0, 48.0), surfaceStroke: rgba(219.0, 198.0, 160.0, 0.6),
    trackFill: rgba(51.0, 60.0, 95.0), textPrimary: rgba(255.0, 253.0, 247.0),
    textSecondary: rgba(207.0, 223.0, 249.0), textMuted: rgba(151.0, 176.0, 211.0),
    accentPrimary: rgba(126.0, 231.0, 255.0), accentSecondary: rgba(255.0, 169.0, 213.0),
    accentWarn: rgba(255.0, 215.0, 146.0), accentDanger: rgba(255.0, 104.0, 102.0),
    accentRegen: rgba(108.0, 244.0, 205.0)
)

private func railStar(_ c: DashCanvas, _ x: Double, _ y: Double, _ r: Double, _ tint: DashColor) {
    let p = DashPath()
    let d = r * 0.23
    p.moveTo(x,y-r)
    p.lineTo(x+d,y-d)
    p.lineTo(x+r*0.8,y)
    p.lineTo(x+d,y+d)
    p.lineTo(x,y+r)
    p.lineTo(x-d,y+d)
    p.lineTo(x-r*0.8,y)
    p.lineTo(x-d,y-d)
    p.close()
    c.fillPath(path:p, color:tint)
}

private func ribbonColor(_ gear: String) -> DashColor {
    if gear == "E" { return rgba(167.0,212.0,255.0) }
    if gear == "D" { return rgba(109.0,229.0,205.0) }
    if gear == "S" { return rgba(109.0,237.0,255.0) }
    if gear == "X1" || gear == "x1" { return rgba(188.0,155.0,255.0) }
    if gear == "X2" || gear == "x2" { return rgba(255.0,101.0,126.0) }
    return rgba(255.0,120.0,180.0)
}

private func silk(_ c: DashCanvas, _ gear: String, _ col: DashColor, _ t: Double, _ p: Double, _ power: Double, _ regen: Bool) {
    let pal = railPalette
    let k = 1.0 - (1.0-p)*(1.0-p)*(1.0-p)
    let fade = withAlpha(col,0.51+power*0.33)
    let phase = regen ? -t : t
    c.save()
    c.clipRect(rect:DashRect(x:0.0,y:196.0,width:366.0,height:150.0))
    c.drawRadialGlow(cx:207.0,cy:297.0,radius:71.0,innerColor:withAlpha(col,0.28),outerColor:withAlpha(col,0.0))
    if gear == "S" {
        for i in 0..<16 {
            let side = i < 8 ? -1.0 : 1.0
            let j = toDouble(i % 8)
            let wing = DashPath()
            wing.moveTo(207.0,300.0)
            wing.quadTo(207.0+41.0*side,315.0,207.0+side*(97.0-6.0*j)*k,239.0+10.0*j+7.0*dSin(t+j/6.0))
            wing.quadTo(207.0+25.0*side,300.0,207.0,300.0)
            c.fillPath(path:wing,color:withAlpha(col,0.16))
            c.strokePath(path:wing,color:fade,lineWidth:1.4)
        }
    } else if gear == "E" {
        c.drawArc(cx:207.0,cy:297.0,radius:35.0,startDeg:0.0,endDeg:360.0,color:fade,lineWidth:1.5)
        c.drawArc(cx:207.0,cy:297.0,radius:46.0,startDeg:0.0,endDeg:360.0,color:fade,lineWidth:1.5)
        for i in 0..<24 {
            let a = phase*0.28+toDouble(i)*0.2617994+(1.0-k)*2.3
            let r = i % 3 == 0 ? 37.0 : 41.0
            c.drawLine(x1:207.0+r*dCos(a),y1:297.0+r*dSin(a),x2:207.0+46.0*dCos(a),y2:297.0+46.0*dSin(a),color:col,width:1.6)
        }
    } else if gear == "D" {
        for i in 0..<6 {
            let h = 277.0+toDouble(i)*5.5+(1.0-k)*45.0
            let a = 28.0*dSin(phase*1.75+toDouble(i)*0.34)
            let wave = DashPath()
            wave.moveTo(0.0,h)
            wave.quadTo(65.0,h+a,138.0,h)
            wave.quadTo(228.0,h-a,315.0,h)
            c.strokePath(path:wave,color:withAlpha(col,0.65-0.07*toDouble(i)),lineWidth:1.45)
        }
        railStar(c,30.0+dRem(16000.0+dRem(phase,8.0)*32.0,256.0),288.0,5.2,pal.textPrimary)
    } else if gear == "X1" || gear == "x1" {
        for i in 0..<2 {
            let loop = DashPath()
            let sign = i == 0 ? 1.0 : -1.0
            loop.moveTo(134.0,297.0+sign*15.0)
            loop.quadTo(207.0,250.0,280.0,297.0-sign*15.0)
            loop.quadTo(207.0,342.0,134.0,297.0+sign*15.0)
            c.strokePath(path:loop,color:fade,lineWidth:1.55)
            let a = phase*0.82+(1.0-k)*2.95
            let x = 207.0+sign*73.0*dCos(a)
            let y = 297.0+sign*18.0*dSin(a)-15.0*dCos(a)
            c.drawRadialGlow(cx:x,cy:y,radius:21.0,innerColor:col,outerColor:withAlpha(col,0.0))
            railStar(c,x,y,10.0,pal.textPrimary)
        }
    } else if gear == "X2" || gear == "x2" {
        for i in 0..<6 {
            let a = t*0.13+toDouble(i)*1.04719755
            let r = 54.0+3.0*dSin(t*1.5)+(1.0-k)*71.0
            let crystal = DashPath()
            crystal.moveTo(207.0,297.0)
            crystal.lineTo(207.0+29.0*dCos(a-0.44),297.0+29.0*dSin(a-0.44))
            crystal.lineTo(207.0+r*dCos(a),297.0+r*dSin(a))
            crystal.lineTo(207.0+29.0*dCos(a+0.44),297.0+29.0*dSin(a+0.44))
            crystal.close()
            c.fillPath(path:crystal,color:withAlpha(col,0.19))
            c.strokePath(path:crystal,color:fade,lineWidth:1.4)
        }
    } else {
        for i in 0..<5 {
            let j = toDouble(i)-2.0
            let h = dSin(t*1.6+j*1.7)*(6.0+power*6.0)
            let fiber = DashPath()
            fiber.moveTo(-18.0,319.0+20.0*j)
            fiber.quadTo(135.0,300.0+j*13.0+h,207.0,297.0)
            fiber.quadTo(269.0,281.0+j*7.0,337.0,241.0-j*19.0-(1.0-k)*60.0)
            c.strokePath(path:fiber,color:i % 2 == 0 ? withAlpha(col,0.53) : rgba(184.0,150.0,255.0,0.55),lineWidth:1.4)
        }
        for j in 0..<2 {
            let a = phase*0.78+toDouble(j)*3.14159
            let x = 207.0+70.0*dCos(a)
            let y = 296.0+11.0*dSin(a)-17.5*dCos(a)
            c.drawRadialGlow(cx:x,cy:y,radius:12.0,innerColor:col,outerColor:withAlpha(col,0.0))
            railStar(c,x,y,5.0,pal.textPrimary)
        }
    }
    railStar(c,207.0,297.0,10.0+2.0*dSin(t*2.0),pal.textPrimary)
    railStar(c,207.0,297.0,5.0,col)
    if p < 1.0 {
        for i in 0..<4 {
            let x = -21.0+350.0*k-toDouble(i)*9.0
            c.drawLine(x1:x-12.0,y1:358.0,x2:x+86.0,y2:196.0,color:withAlpha(col,dSin(p*3.14159)*(0.79-0.19*toDouble(i))),width:2.0+toDouble(i))
        }
    }
    c.restore()
}

func drawAstralKafkaTheme(canvas: DashCanvas, powerFX: PowerFXState, reactiveFX: ReactiveThemeState, snapshot: TelemetrySnapshot) {
    let s = snapshot
    let ctx = beginReactiveThemeFrame(themeKey:"kafka_nocturne",canvas:canvas,state:reactiveFX,powerFX:powerFX,s:s)
    let pal = railPalette
    let white = pal.textPrimary
    let gold = rgba(233.0,204.0,150.0)
    let mute = rgba(190.0,189.0,209.0)
    let gear = ctx.signals.hasVehicleGear ? ctx.fx.activeGearLabel : ""
    let col = ribbonColor(gear)
    let t = ctx.now
    let nav = ctx.signals.isNavActive
    let speed = dashboardSpeedText(s)
    let pct = dClamp(s.speedKmh/dMax(1.0,s.maxScaleKmh),0.0,1.0)
    let w = s.vehiclePowerWatts ?? 0.0
    let regen = ctx.signals.hasPower && w < 0.0
    let part = regen ? ctx.fx.loadRegenFrac : ctx.fx.loadOutFrac
    let tint = regen ? pal.accentRegen : col
    let shift = ctx.signals.hasVehicleGear && !ctx.fx.didSnap ? dClamp(ctx.fx.gearShiftElapsedSec/0.53333333,0.0,1.0) : 1.0
    let trip = formatSingleMetric(kind:MetricKind.tripDistance,ctx:ctx,pal:pal)
    let range = resolveMetricSlot(blePrimary:MetricKind.vehicleRange,gpsFallback:MetricKind.avgSpeed,ctx:ctx,pal:pal)
    let avg = formatSingleMetric(kind:MetricKind.avgSpeed,ctx:ctx,pal:pal)
    let clock = formatSingleMetric(kind:MetricKind.clock,ctx:ctx,pal:pal)
    let status = formatSingleMetric(kind:MetricKind.sourceStatus,ctx:ctx,pal:pal)
    let parked = s.speedKmh < 0.5
    canvas.save()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    canvas.drawImage(name:"velvet",cx:424.0,cy:240.0,width:848.0,height:480.0)
    canvas.drawRadialGlow(cx:456.0,cy:193.0,radius:268.0,innerColor:withAlpha(col,0.19+0.025*dSin(t)),outerColor:withAlpha(col,0.0))

    // The orrery is behind the hat and shoulders. Keep all readouts outside native UI.
    let end = 147.6+244.8*pct
    if pct > 0.001 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:186.0,startDeg:147.6,endDeg:end,color:col,lineWidth:4.2)
    }
    let x = 452.0+186.0*dCos(end*0.01745329252)
    let y = 246.0+186.0*dSin(end*0.01745329252)
    canvas.drawRadialGlow(cx:x,cy:y,radius:20.0,innerColor:col,outerColor:withAlpha(col,0.0))
    railStar(canvas,x,y,12.0,white)
    for i in 0..<8 {
        let edge = t*0.095+toDouble(i)*0.785398
        let r = 203.0+9.0*dSin(toDouble(i))
        let sparkX = 452.0+r*dCos(edge)
        let sparkY = 246.0+r*dSin(edge)
        canvas.drawRadialGlow(cx:sparkX,cy:sparkY,radius:9.0,innerColor:withAlpha(col,0.61),outerColor:withAlpha(col,0.0))
        railStar(canvas,sparkX,sparkY,4.0,white)
    }
    let n = roundInt(dRem(t*7.5,28.0)) % 28
    let key = "k" + fmt0(toDouble(n))
    canvas.drawImage(name:key,cx:476.0,cy:250.0,width:388.0,height:412.0)
    railStar(canvas,422.0,121.0,6.0+3.0*dSin(t*2.0),withAlpha(white,0.61))
    for j in 0..<3 {
        let a = toDouble(j)
        let ribbon = DashPath()
        ribbon.moveTo(274.0,411.0-14.0*a)
        ribbon.quadTo(362.0,370.0+21.0*a,472.0,365.0)
        ribbon.quadTo(553.0,356.0-9.0*a,674.0,247.0+39.0*a)
        canvas.strokePath(path:ribbon,color:withAlpha(j == 0 ? gold : col,0.79-0.16*a),lineWidth:1.35)
    }
    canvas.save()
    canvas.translate(dx:265.0,dy:67.0)
    silk(canvas,gear,col,t,shift,part,regen)
    canvas.restore()
    if shift < 1.0 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:195.0,startDeg:117.0+180.0*shift,endDeg:117.0+333.0*shift,color:withAlpha(white,dSin(shift*3.14159)),lineWidth:4.0)
    }

    // A fixed camera follows the engine. The time-integrated rail phase scrolls sleepers.
    let trainX = 128.0+dMin(195.0,dMax(0.0,s.speedKmh)*3.6)
    if !parked {
        for k in 0..<24 {
            let tie = (toDouble(k)-ctx.fx.warpPhase)*38.0
            canvas.drawLine(x1:tie,y1:451.0,x2:tie-7.0,y2:456.0,color:withAlpha(gold,0.83),width:1.7)
        }
        for k in 0..<10 {
            let sx = trainX+315.0-dRem(ctx.fx.starPhase*285.0+toDouble(k)*29.0,285.0)
            railStar(canvas,sx,398.0+14.0*dSin(toDouble(k)*2.1),1.5+toDouble(k%3),withAlpha(white,0.48))
        }
    }
    canvas.drawImage(name:"express",cx:trainX+219.0,cy:422.0,width:438.0,height:80.0)
    canvas.drawRadialGlow(cx:trainX+364.0,cy:430.0,radius:18.0+4.0*dSin(t*2.0),innerColor:withAlpha(gold,0.62),outerColor:withAlpha(gold,0.0))
    railStar(canvas,trainX+364.0,430.0,6.0,white)
    canvas.restore()

    canvas.save()
    canvas.clipOutKeepouts()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    if nav {
        canvas.fillLinearGradient(rect:DashRect(x:0.0,y:44.0,width:270.0,height:310.0),x1:0.0,y1:240.0,x2:0.0,y2:354.0,colors:[rgba(17.0,9.0,24.0),rgba(17.0,9.0,24.0,0.0)])
        let slot = SlotPlacement(rect:DashRect(x:6.0,y:48.0,width:254.0,height:210.0),alpha:1.0,scale:1.0)
        drawNavViewportWidget(canvas:canvas,slot:slot,slideOffsetX:0.0,ctx:ctx,pal:pal,frameStyle:NavFrameStyle.seamlessVignette)
    } else {
        for j in 0..<25 {
            let a = 2.552+toDouble(j)*0.0491
            let on = (regen ? 24.0-toDouble(j) : toDouble(j)) < part*25.0
            if on {
                canvas.drawLine(x1:161.0+137.0*dCos(a),y1:206.0+137.0*dSin(a),x2:161.0+128.0*dCos(a),y2:206.0+128.0*dSin(a),color:tint,width:4.1)
            }
        }
        if parked {
            let volts = ctx.battery.voltageText ?? clock.value
            canvas.drawText(text:volts,x:84.0,y:315.0,size:21.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,monoDigits:true)
            canvas.drawText(text:"均速 "+avg.value+" "+avg.unit,x:197.0,y:315.0,size:16.0,weight:DashFontWeight.semibold,color:mute,align:DashTextAlign.center)
        } else {
            let sign = regen ? -1.0 : 1.0
            for j in 0..<5 {
                let phase = t*2.25*sign+toDouble(j)*0.52
                let amp = 4.0+part*15.0
                let y0 = 310.0+toDouble(j)*2.0
                let chord = DashPath()
                chord.moveTo(0.0,y0)
                for k in 1..<17 {
                    let xx = toDouble(k)*20.0
                    let lift = dMax(0.0,xx-208.0)*(0.095+0.056*toDouble(j))
                    chord.lineTo(xx,y0+amp*dSin(phase+xx*0.048)*dSin(0.00973*xx)-lift)
                }
                chord.lineTo(375.0,293.0-9.0*toDouble(j))
                canvas.strokePath(path:chord,color:j == 1 ? withAlpha(white,0.87) : withAlpha(tint,0.7-toDouble(j)*0.11),lineWidth:j == 1 ? 1.8 : 1.3)
            }
            railStar(canvas,295.0+14.0*dSin(t),299.0,6.0,white)
        }
    }
    if ctx.signals.hasVehicleGear {
        let gs = strLen(gear)>1 ? (nav ? 29.0 : 39.0) : (nav ? 41.0 : 54.0)
        canvas.drawText(text:gear,x:nav ? 295.0 : 231.0,y:85.0,size:gs,weight:DashFontWeight.heavy,color:col,align:DashTextAlign.center,glowColor:pal.bgPrimary)
    } else if !nav {
        railStar(canvas,229.0,86.0,16.0,gold)
        railStar(canvas,229.0,86.0,8.0,col)
    }
    let sp = strLen(speed)>2 ? (nav ? 87.0 : 105.0) : (nav ? 103.0 : 143.0)
    canvas.drawText(text:speed,x:nav ? 136.0 : 148.0,y:nav ? 315.0 : 193.0,size:sp,weight:DashFontWeight.heavy,color:white,align:DashTextAlign.center,monoDigits:true,glowColor:withAlpha(col,0.26),kern:-3.0)
    let ty = nav ? 377.0 : 274.0
    let readout = ctx.signals.hasPower ? (fmt0(w)+" W") : (fmt2(s.longitudinalG)+" G")
    canvas.drawText(text:"km/h",x:nav ? 74.0 : 83.0,y:ty,size:21.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center)
    let slash = nav ? 109.0 : 119.0
    canvas.drawLine(x1:slash+3.0,y1:ty-10.0,x2:slash-3.0,y2:ty+10.0,color:gold,width:1.5)
    canvas.drawText(text:readout,x:nav ? 179.0 : 190.0,y:ty,size:strLen(readout)>7 ? 19.0 : (strLen(readout)>6 ? 22.0 : 26.0),weight:DashFontWeight.bold,color:tint,align:DashTextAlign.center,monoDigits:true)
    if hasPriorityTirePressure(ctx) {
        if nav {
            canvas.fillLinearGradient(rect:DashRect(x:0.0,y:389.0,width:262.0,height:34.0),x1:0.0,y1:391.0,x2:0.0,y2:422.0,colors:[rgba(17.0,9.0,24.0,0.0),rgba(17.0,9.0,24.0,0.68),rgba(17.0,9.0,24.0,0.0)])
        }
        drawTirePressureWidget(canvas:canvas,rect:DashRect(x:27.0,y:nav ? 394.0 : 337.0,width:229.0,height:26.0),ctx:ctx,pal:pal,showFrame:false)
    }
    if !nav {
        railStar(canvas,43.0,388.0,7.0,gold)
        canvas.drawText(text:"本次",x:60.0,y:388.0,size:16.0,weight:DashFontWeight.semibold,color:gold,align:DashTextAlign.left)
        canvas.drawText(text:trip.value+" km",x:107.0,y:388.0,size:strLen(trip.value)>6 ? 18.0 : 23.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.left,monoDigits:true)
    }

    // Represent only vehicle battery in the ring. Fall back to clock and source.
    let level = ctx.battery.percent ?? -1
    let charge = level >= 0 && level < 16 ? pal.accentDanger : gold
    if level >= 0 {
        let angle = 144.0+252.0*toDouble(level)/100.0
        if level > 0 {
            canvas.drawArc(cx:738.0,cy:346.0,radius:75.0,startDeg:144.0,endDeg:angle,color:charge,lineWidth:4.0)
        }
        railStar(canvas,738.0+75.0*dCos(angle*0.01745329252),346.0+75.0*dSin(angle*0.01745329252),7.0,white)
        let bolt = DashPath()
        bolt.moveTo(742.0,286.0)
        bolt.lineTo(729.0,303.0)
        bolt.lineTo(737.0,303.0)
        bolt.lineTo(734.0,312.0)
        bolt.lineTo(748.0,296.0)
        bolt.lineTo(740.0,296.0)
        bolt.close()
        canvas.fillPath(path:bolt,color:charge)
    } else {
        railStar(canvas,738.0,301.0,8.0,gold)
    }
    let main = level >= 0 ? ctx.battery.percentText : (ctx.battery.voltageText ?? clock.value)
    let unit = range.unit == "" ? "" : " "+range.unit
    let sub = range.label == "续航" || range.label == "剩余续航" ? range.value+unit : (ctx.battery.voltageText ?? status.value)
    let size = strLen(main)>4 ? 31.0 : (strLen(main)>3 ? 37.0 : 45.0)
    canvas.drawText(text:main,x:738.0,y:337.0,size:size,weight:DashFontWeight.heavy,color:level >= 0 && level < 16 ? charge : white,align:DashTextAlign.center,monoDigits:true)
    let auxiliary = level >= 0 ? sub : status.value
    canvas.drawText(text:auxiliary,x:738.0,y:376.0,size:strLen(auxiliary)>7 ? 17.0 : 21.5,weight:DashFontWeight.bold,color:gold,align:DashTextAlign.center,monoDigits:true)
    canvas.restore()
}
