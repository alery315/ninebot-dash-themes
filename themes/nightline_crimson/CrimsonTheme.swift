// @ninebot-theme
// id: nightline_crimson
// name: NIGHTLINE CRIMSON
// author: Trailblazer
// entry: drawCrimsonTheme
// reactive: true
// navigation: true
// mapBackdrop: false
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

// Keep the reported gear for the HUD. Only the artwork is shared.
private func nightPassenger(_ gear:String) -> String {
    if gear == "D" { return "2" }
    if gear == "S" { return "3" }
    if gear == "X1" || gear == "x1" || gear == "X2" || gear == "x2" { return "4" }
    return "0"
}

private func nightName(_ id:String) -> String {
    if id == "2" { return "XUAN QUAN" }
    if id == "3" { return "FIREFLY" }
    if id == "4" { return "ACHERON" }
    return "KAFKA"
}

// Fixed roots and animated tips. Two tangent-matched quadratics per side.
private func hairLock(_ c:DashCanvas,_ x:Double,_ y:Double,_ ax:Double,_ ay:Double,_ bx:Double,_ by:Double,_ ex:Double,_ ey:Double,_ w:Double,_ shade:DashColor) {
    let p = DashPath()
    let a = x*0.25+ax*0.75
    let b = y*0.25+ay*0.75
    let u = ex*0.25+bx*0.75
    let v = ey*0.25+by*0.75
    let midX = (a+u)*0.5
    let midY = (b+v)*0.5
    p.moveTo(x,y)
    p.quadTo(a,b,midX,midY)
    p.quadTo(u,v,ex,ey)
    p.quadTo(u+w,v+w*0.50,midX+w,midY+w*0.63)
    p.quadTo(a+w,b+w*0.76,x,y)
    p.close()
    c.fillPath(path:p,color:shade)
    c.strokePath(path:p,color:rgba(46.0,13.0,53.0,0.30),lineWidth:0.55)
}

private func nightDuration(_ value:Double) -> String {
    let raw = dMax(0.0,value)
    let seconds = raw - dRem(raw,1.0)
    let h = (seconds - dRem(seconds,3600.0)) / 3600.0
    let m = (dRem(seconds,3600.0) - dRem(seconds,60.0)) / 60.0
    let s = dRem(seconds,60.0)
    let mm = (m < 10.0 ? "0" : "") + fmt0(m)
    let ss = (s < 10.0 ? "0" : "") + fmt0(s)
    return fmt0(h) + ":" + mm + ":" + ss
}

private func nightStat(_ c:DashCanvas, _ x:Double, _ y:Double, _ key:String, _ number:String, _ unit:String) {
    let tone = rgba(240.0,204.0,157.0)
    let wide = strLen(number) > 4
    let size = unit == "" ? (strLen(number)>8 ? 14.0 : (strLen(number)>7 ? 16.0 : 18.0)) : (strLen(number)>5 ? 14.5 : (wide ? 16.5 : 19.0))
    c.drawText(text:key,x:x,y:y,size:12.0,weight:DashFontWeight.bold,color:tone,align:DashTextAlign.left)
    c.drawText(text:number,x:x+36.0,y:y-0.5,size:size,weight:DashFontWeight.bold,color:railPalette.textPrimary,align:DashTextAlign.left,monoDigits:true)
    if unit != "" {
        c.drawText(text:unit,x:x+(wide ? 90.0 : 85.0),y:y+1.0,size:12.0,weight:DashFontWeight.semibold,color:rgba(212.0,202.0,218.0),align:DashTextAlign.left)
    }
}

private func ribbonColor(_ gear: String) -> DashColor {
    if gear == "D" { return rgba(109.0,229.0,205.0) }
    if gear == "S" { return rgba(255.0,62.0,66.0) }
    if gear == "X1" || gear == "x1" { return rgba(255.0,162.0,55.0) }
    return rgba(255.0,120.0,180.0)
}

private func crimsonGlow(_ c:DashCanvas,_ x:Double,_ y:Double,_ r:Double,_ color:DashColor,_ a:Double) {
    c.drawRadialGlow(cx:x,cy:y,radius:r,innerColor:withAlpha(color,a),outerColor:withAlpha(color,0.0))
}

// Coordinates are relative to the cropped art. The masks and effects move together.
private func crimsonScene(_ c:DashCanvas,_ rider:String,_ tone:DashColor,_ t:Double,_ air:Double,_ drive:Double,_ back:Bool) {
    let white = railPalette.textPrimary
    let sparkle = 0.5+0.5*dSin(t*2.65)
    let rate = air/6.283185307
    let f = back ? 1.0-rate : rate
    let flash = 0.27+0.64*drive
    let drift = dSin(air)*5.0+dSin(t*1.71)*1.9
    let wake = dSin(air-0.57)*7.0
    let period = dRem(t,8.0)
    let blink = period < 4.0 ? dAbs(period-1.33) : dAbs(period-5.78)
    if blink < 0.17 {
        let eyelid = blink < 0.079 ? "2" : "1"
        c.drawImage(name:"lid"+rider+"f"+eyelid,cx:224.0,cy:152.0,width:168.0,height:160.0)
    }
    if rider == "0" {
        hairLock(c,292.0,119.0,345.0,177.0,366.0,89.0+wake,410.0+drift,133.0+wake,1.9,rgba(211.0,98.0,150.0,0.80))
        hairLock(c,185.0,113.0,157.0,209.0,89.0,111.0+drift,52.0,201.0+wake,-2.6,rgba(130.0,41.0,84.0))
        for i in 0..<3 {
            let j = toDouble(i)
            let x = i == 0 ? 389.0 : (i == 1 ? 295.0 : 348.0)
            let y = i == 0 ? 209.0 : (i == 1 ? 309.0 : 288.0)
            let u = 29.0+72.0*j
            let v = 304.0+27.0*j
            let h = (y+v)*0.5+12.0*dSin(air+j)
            let cord = DashPath()
            cord.moveTo(x,y)
            cord.quadTo((x+u)*0.5,h,u,v)
            c.strokePath(path:cord,color:withAlpha(tone,0.3+0.48*drive),lineWidth:1.35)
            let p = dRem(f+j/3.0,1.0)
            let px = x+(u-x)*p
            let py = (1.0-p)*(1.0-p)*y+2.0*(1.0-p)*p*h+p*p*v
            crimsonGlow(c,px,py,13.0,tone,flash)
            railStar(c,px,py,3.3+2.0*drive,white)
        }
        let bx = 365.0+31.0*dSin(0.85*t)
        let by = 65.0+16.0*dSin(1.7*t)
        for j in 0..<2 {
            let span = (j == 0 ? 1.0 : -1.0)*(7.2+4.8*dSin(10.0*t))
            let wing = DashPath()
            wing.moveTo(bx,by)
            wing.quadTo(bx+span*0.33,by-9.0,bx+span,by-11.0)
            wing.quadTo(bx+span,by-2.0,bx+span*0.45,by)
            wing.quadTo(bx+span*0.75,by+7.0,bx,by)
            c.fillPath(path:wing,color:withAlpha(tone,0.72))
            c.strokePath(path:wing,color:withAlpha(white,0.75),lineWidth:0.9)
        }
        crimsonGlow(c,bx,by,18.0,tone,0.50)
    } else if rider == "2" {
        hairLock(c,286.0,142.0,322.0,99.0,361.0+drift,223.0,410.0,119.0+wake,3.2,rgba(241.0,221.0,185.0,0.72))
        hairLock(c,137.0,133.0,107.0,79.0,79.0,125.0+drift,48.0,67.0+wake,-1.65,rgba(250.0,247.0,214.0,0.7))
        crimsonGlow(c,423.0,92.0,19.0,tone,0.23+0.4*sparkle)
        for i in 0..<4 {
            let j = toDouble(i)
            let p = dRem(f+j*0.25,1.0)
            let x = 146.0+279.0*p
            let y = 315.0-74.0*p-12.0*p*p
            let wave = DashPath()
            wave.moveTo(142.0,316.0)
            wave.quadTo(230.0,301.0+8.0*j+drift,311.0,268.0+4.0*j)
            wave.quadTo(384.0,231.0+wake,446.0,224.0-7.0*j)
            c.strokePath(path:wave,color:withAlpha(tone,flash*(0.44-j*0.07)),lineWidth:1.25)
            crimsonGlow(c,x,y,22.0,tone,dSin(p*3.14159)*flash)
            railStar(c,x,y,5.0+3.0*drive,withAlpha(white,dSin(p*3.14159)))
        }
    } else if rider == "3" {
        hairLock(c,201.0,205.0,169.0,266.0,106.0+drift,189.0,58.0,244.0+wake,2.8,rgba(255.0,232.0,223.0,0.72))
        hairLock(c,285.0,144.0,320.0,156.0,366.0,67.0+drift,397.0,142.0+wake,-2.0,rgba(255.0,236.0,222.0,0.75))
        crimsonGlow(c,98.0,158.0,24.0,tone,0.45+0.32*sparkle+0.22*drive)
        crimsonGlow(c,211.0,281.0,25.0+8.0*drive,tone,flash)
        for j in 0..<3 {
            let n = toDouble(j)
            let p = dRem(f+n/3.0,1.0)
            let x = 135.0+271.0*p
            let y = 352.0-18.0*p-96.0*p*p
            let path = DashPath()
            path.moveTo(122.0,350.0+n*4.0)
            path.quadTo(300.0,355.0+drift,413.0,225.0-n*7.0)
            c.strokePath(path:path,color:withAlpha(tone,flash*(0.72-n*0.16)),lineWidth:1.0+n*0.6)
            crimsonGlow(c,x,y,23.0,tone,flash*dSin(p*3.14159))
        }
    } else {
        hairLock(c,210.0,106.0,155.0,167.0,76.0,95.0+wake,44.0,175.0+drift,-2.9,rgba(241.0,211.0,211.0,0.8))
        hairLock(c,232.0,161.0,178.0,202.0,98.0+drift,177.0,75.0,243.0+wake,2.1,rgba(255.0,230.0,231.0,0.7))
        let angle = 216.0+166.0*f
        c.drawArc(cx:253.0,cy:117.0,radius:109.0,startDeg:angle-26.0,endDeg:angle,color:withAlpha(tone,flash),lineWidth:2.0)
        for j in 0..<2 {
            let p = dRem(f+toDouble(j)*0.5,1.0)
            let x = 207.0+274.0*p
            let y = 296.0-116.0*p-27.0*p*p
            let glow = flash*dSin(p*3.14159)
            c.drawLine(x1:x,y1:y,x2:x-26.0,y2:y+12.0+5.0*p,color:withAlpha(tone,glow),width:3.3)
            crimsonGlow(c,x,y,16.0+drive*16.0,tone,glow)
            railStar(c,x,y,4.0+5.0*drive,withAlpha(white,glow))
        }
    }
}

private func enTurn(_ turn:NavigationManeuver) -> String {
    if turn == NavigationManeuver.left { return "LEFT" }
    if turn == NavigationManeuver.right { return "RIGHT" }
    if turn == NavigationManeuver.slightLeft { return "BEAR LEFT" }
    if turn == NavigationManeuver.slightRight { return "BEAR RIGHT" }
    if turn == NavigationManeuver.sharpLeft { return "SHARP LEFT" }
    if turn == NavigationManeuver.sharpRight { return "SHARP RIGHT" }
    if turn == NavigationManeuver.uTurn { return "U-TURN" }
    if turn == NavigationManeuver.roundabout { return "ROUNDABOUT" }
    if turn == NavigationManeuver.arrive { return "ARRIVE" }
    if turn == NavigationManeuver.straight { return "STRAIGHT" }
    return "ROUTE"
}
private func navMeters(_ distance:Double) -> String {
    if distance < 0.0 { return "--" }
    if distance < 1000.0 { return fmt0(distance)+" m" }
    return fmt1(distance/1000.0)+" km"
}
private func routeEN(_ c:DashCanvas,_ ctx:DashThemeContext,_ col:DashColor) {
    let nav = ctx.effectiveNav
    let ink = rgba(6.0,12.0,26.0,0.95)
    let white = railPalette.textPrimary
    let pathCol = rgba(110.0,240.0,227.0)
    let active = nav.status == NavigationStatus.navigating
    let turn = nav.maneuver
    let phase = nav.status == NavigationStatus.arrived ? "ARRIVED" : (nav.status == NavigationStatus.rerouting ? "REROUTING" : (nav.status == NavigationStatus.error ? "NO ROUTE" : "PLANNING"))
    c.save()
    c.clipRect(rect:DashRect(x:4.0,y:46.0,width:259.0,height:172.0))
    c.fillRect(rect:DashRect(x:4.0,y:46.0,width:259.0,height:172.0),color:ink)
    if active {
        c.save()
        c.clipRect(rect:DashRect(x:6.0,y:101.0,width:254.0,height:86.0))
        for j in 0..<9 {
            let x = toDouble(j)*34.0
            c.drawLine(x1:x,y1:94.0,x2:x-36.0,y2:197.0,color:rgba(78.0,110.0,153.0,0.27),width:1.0)
        }
        for j in 0..<5 {
            let y = 98.0+toDouble(j)*25.0
            c.drawLine(x1:6.0,y1:y,x2:260.0,y2:y-23.0,color:rgba(78.0,110.0,153.0,0.27),width:1.0)
        }
        let path = DashPath()
        let points = nav.upcomingPoints
        if points.count >= 2 {
            var started = false
            for p in points {
                let x = 133.0+p.x*0.78
                let y = 169.0+p.y*0.78
                if started {
                    path.lineTo(x,y)
                } else {
                    path.moveTo(x,y)
                    started = true
                }
            }
            c.strokePath(path:path,color:withAlpha(pathCol,0.25),lineWidth:11.0)
            c.strokePath(path:path,color:pathCol,lineWidth:5.0)
            c.fillCircle(cx:133.0,cy:169.0,radius:8.0,color:white)
            c.fillCircle(cx:133.0,cy:169.0,radius:4.0,color:ink)
        } else {
            c.drawText(text:"ROUTE",x:133.0,y:125.0,size:13.0,weight:DashFontWeight.bold,color:col,align:DashTextAlign.center)
            c.drawText(text:fmt0(dClamp(nav.routeProgress,0.0,1.0)*100.0)+"%",x:133.0,y:155.0,size:29.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center)
        }
        c.restore()
        drawNavTurnGlyph(canvas:c,cx:36.0,cy:74.0,scale:1.55,maneuver:turn,color:pathCol)
        c.drawText(text:enTurn(turn),x:73.0,y:60.0,size:13.0,weight:DashFontWeight.bold,color:col,align:DashTextAlign.left,kern:1.0)
        c.drawText(text:navMeters(nav.nextTurnDistanceMeters),x:72.0,y:85.0,size:nav.nextTurnDistanceMeters >= 1000.0 ? 22.0 : 27.0,weight:DashFontWeight.heavy,color:white,align:DashTextAlign.left,monoDigits:true)
        c.drawText(text:navMeters(nav.remainingDistanceMeters),x:15.0,y:201.0,size:17.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.left,monoDigits:true)
        let eta = nav.remainingDurationSeconds < 0.0 ? "-- min" : fmt0(nav.remainingDurationSeconds/60.0)+" min"
        c.drawText(text:eta,x:252.0,y:201.0,size:17.0,weight:DashFontWeight.bold,color:pathCol,align:DashTextAlign.right,monoDigits:true)
    } else {
        railStar(c,133.0,101.0,23.0,col)
        c.drawText(text:phase,x:133.0,y:146.0,size:23.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center)
    }
    c.restore()
}

private func starTrails(_ c: DashCanvas, _ u:DashColor, _ force:Double, _ sign:Double, _ phase:Double, _ orbit:Double) {
    if force <= 0.01 { return }
    let white = railPalette.textPrimary
    let a = dMin(1.0,force)
    c.save()
    c.clipRect(rect:DashRect(x:237.0,y:44.0,width:433.0,height:357.0))
    c.drawRadialGlow(cx:452.0,cy:221.0,radius:222.0,innerColor:withAlpha(u,force*0.065),outerColor:withAlpha(u,0.0))
    for j in 0..<26 {
        let n = toDouble(j)
        let angle = n*2.39996+0.17*orbit
        let age = dRem(n*0.618+phase,1.0)
        let d = sign < 0.0 ? 1.0-age : age
        let radius = 119.0+119.0*d*d
        let tail = sign*force*(6.0+d*49.0)
        let dx = dCos(angle)
        let dy = dSin(angle)
        let x = 451.0+radius*dx
        let y = 216.0+radius*dy
        let vis = a*dSin(age*3.14159265)
        c.drawLine(x1:x,y1:y,x2:x-dx*tail,y2:y-dy*tail,color:withAlpha(u,vis*0.57),width:1.7)
        c.drawLine(x1:x,y1:y,x2:x-dx*tail*0.29,y2:y-dy*tail*0.29,color:withAlpha(white,vis*0.8),width:1.4)
    }
    for j in 0..<5 {
        let radius = 183.0+toDouble(j)*5.0
        let head = 2.0*orbit+toDouble(j)*1.256637
        let length = (force*0.75+0.08)/9.0
        for k in 0..<9 {
            let value = toDouble(k)
            let p1 = head-sign*value*length
            let p2 = p1-sign*length
            let visibility = (1.0-value/9.0)*a
            c.drawArc(cx:452.0,cy:246.0,radius:radius,startDeg:dMin(p1,p2)*57.29578,endDeg:dMax(p1,p2)*57.29578,color:withAlpha(k == 0 ? white : u,visibility),lineWidth:1.25+2.4*visibility)
        }
        let x = 452.0+radius*dCos(head)
        let y = 246.0+radius*dSin(head)
        c.drawRadialGlow(cx:x,cy:y,radius:22.0,innerColor:withAlpha(u,0.93*a),outerColor:withAlpha(u,0.0))
        railStar(c,x,y,8.0,withAlpha(white,a))
    }
    c.restore()
}
func drawCrimsonTheme(canvas: DashCanvas, powerFX: PowerFXState, reactiveFX: ReactiveThemeState, snapshot: TelemetrySnapshot) {
    let s = snapshot
    // Read per-dashboard history before the host refreshes the reactive channels.
    let priorSpeed = reactiveFX.deltaSpeedFrac
    let priorG = reactiveFX.warpSurge
    let priorLight = reactiveFX.warpPhase
    let holdLeft = reactiveFX.starPhase
    let priorAir = reactiveFX.ambientPhase
    let priorOrbit = reactiveFX.railPulsePhase
    let ctx = beginReactiveThemeFrame(themeKey:"nightline_crimson",canvas:canvas,state:reactiveFX,powerFX:powerFX,s:s)
    let dt = ctx.fx.dt
    let demo = s.isSimulated || s.telemetrySource == TelemetrySource.demo
    let direct = demo || (s.telemetrySource == TelemetrySource.vehicleBLE && s.bleConnected)
    let v = direct ? dMax(0.0,s.speedKmh) : 0.0
    let restart = ctx.fx.didSnap || !direct || dt <= 0.0 || dt > 0.60 || priorSpeed < 0.0
    let speedEMA = restart ? v : priorSpeed+(v-priorSpeed)*(1.0-dExp(-dt/0.34))
    let fromSpeed = restart ? 0.0 : (speedEMA-priorSpeed)/(35.30394*dt)
    let imu = dClamp(s.longitudinalG,-0.75,0.75)
    let agrees = imu*fromSpeed > 0.0 && dAbs(imu) >= 0.012 && dAbs(imu-fromSpeed) < 0.25
    let valid = !restart && v >= 0.5 && dAbs(fromSpeed)>0.013 && dAbs(fromSpeed)<0.85
    let target = valid ? (agrees ? 0.68*imu+0.32*fromSpeed : fromSpeed) : 0.0
    let signed = restart || v < 0.5 ? 0.0 : priorG+(target-priorG)*(1.0-dExp(-dt/0.105))
    // Visual envelope only. Never feed the held peak into the displayed G estimate.
    let amp = dAbs(signed)
    let onset = dMax(0.0,amp-0.010)
    let light = amp <= 0.020 ? onset*10.0 : (amp < 0.120 ? 0.10+(amp-0.020)*7.5 : dMin(1.0,0.85+(amp-0.120)*5.0))
    let resetLight = restart || v < 0.5 || (signed*priorG < 0.0 && amp > 0.010)
    let rising = light >= priorLight
    let remaining = resetLight || rising ? 0.30 : dMax(0.0,holdLeft-dt)
    let fadeTime = dMax(0.0,dt-holdLeft)
    let intensity = resetLight || rising ? light : light+(priorLight-light)*dExp(-fadeTime/0.18)
    let signG = signed < 0.0 ? -1.0 : 1.0
    let force = intensity*1.24
    reactiveFX.warpPhase = intensity
    reactiveFX.starPhase = remaining
    let air = dRem((ctx.fx.didSnap ? 0.0 : priorAir)+dt*(1.6+0.023*v+3.0*intensity),6.283185307)
    let orbit = dRem((ctx.fx.didSnap ? 0.0 : priorOrbit)+dt*(0.09+0.71*intensity*signG)+6.283185307,6.283185307)
    // These writable channels persist on the installed theme instance, not the vehicle.
    reactiveFX.deltaSpeedFrac = direct ? speedEMA : -1.0
    reactiveFX.warpSurge = signed
    reactiveFX.ambientPhase = air
    reactiveFX.railPulsePhase = orbit
    let pal = railPalette
    let white = pal.textPrimary
    let gold = rgba(233.0,204.0,150.0)
    let mute = rgba(190.0,189.0,209.0)
    let gear = ctx.signals.hasVehicleGear ? ctx.fx.activeGearLabel : ""
    let style = gear == "X2" || gear == "x2" ? "X1" : gear
    let col = ribbonColor(style)
    let t = ctx.now
    let nav = ctx.signals.isNavActive
    let speed = direct ? dashboardSpeedText(s) : "--"
    // Reference scales only. Never cap the numeric telemetry readouts.
    let pct = dClamp(v/100.0,0.0,1.0)
    let w = s.vehiclePowerWatts ?? 0.0
    let regen = ctx.signals.hasPower && w < 0.0
    let part = dClamp(dAbs(w)/10000.0,0.0,1.0)
    let tint = regen ? pal.accentRegen : col
    let flow = regen ? pal.accentRegen : (signed < -0.010 ? rgba(187.0,164.0,255.0) : col)
    let shift = ctx.signals.hasVehicleGear && !ctx.fx.didSnap ? dClamp(ctx.fx.gearShiftElapsedSec/0.53333333,0.0,1.0) : 1.0
    let trip = formatSingleMetric(kind:MetricKind.tripDistance,ctx:ctx,pal:pal)
    let avg = formatSingleMetric(kind:MetricKind.avgSpeed,ctx:ctx,pal:pal)
    let clock = formatSingleMetric(kind:MetricKind.clock,ctx:ctx,pal:pal)
    let parked = v < 0.5
    canvas.save()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    let rider = nightPassenger(gear)
    let lastRider = nightPassenger(ctx.fx.previousGearLabel)
    canvas.drawImage(name:"sky"+rider,cx:424.0,cy:240.0,width:848.0,height:480.0)
    if shift < 1.0 && lastRider != rider {
        let blend = shift*shift*(3.0-2.0*shift)
        canvas.drawImage(name:"sky"+lastRider,cx:424.0,cy:240.0,width:848.0,height:480.0,alpha:1.0-blend)
    }

    canvas.drawRadialGlow(cx:456.0,cy:193.0,radius:268.0,innerColor:withAlpha(col,0.127+0.025*dSin(t)),outerColor:withAlpha(col,0.0))

    let breath = dSin(t*1.86)*1.45
    let approach = (1.0-shift)*(1.0-shift)
    let drift = 0.85*dSin(t*0.93)+approach*8.0
    let pos = breath+approach*4.0
    canvas.save()
    canvas.translate(dx:208.0+drift,dy:38.0+pos)
    canvas.drawImage(name:"body"+rider,cx:300.0,cy:190.0,width:600.0,height:380.0)
    crimsonScene(canvas,rider,col,t,air,dMin(1.0,0.65*part+0.65*force+approach*0.4),regen || signed < -0.01)
    canvas.restore()
    starTrails(canvas,flow,force*0.57,signG,air/6.283185307,orbit)
    canvas.drawImage(name:"rail",cx:424.0,cy:240.0,width:848.0,height:480.0)
    let end = 147.6+244.8*pct
    if pct > 0.001 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:186.0,startDeg:147.6,endDeg:end,color:withAlpha(flow,0.48),lineWidth:1.65)
    }
    let x = 452.0+186.0*dCos(end*0.01745329252)
    let y = 246.0+186.0*dSin(end*0.01745329252)
    canvas.drawRadialGlow(cx:x,cy:y,radius:20.0,innerColor:col,outerColor:withAlpha(col,0.0))
    railStar(canvas,x,y,12.0,white)
    for i in 0..<4 {
        let edge = orbit+toDouble(i)*1.570796
        let r = 203.0+9.0*dSin(toDouble(i))
        let sparkX = 452.0+r*dCos(edge)
        let sparkY = 246.0+r*dSin(edge)
        canvas.drawRadialGlow(cx:sparkX,cy:sparkY,radius:9.0,innerColor:withAlpha(col,0.61),outerColor:withAlpha(col,0.0))
        railStar(canvas,sparkX,sparkY,4.0,white)
    }
    if shift < 1.0 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:195.0,startDeg:117.0+180.0*shift,endDeg:117.0+333.0*shift,color:withAlpha(white,dSin(shift*3.14159)),lineWidth:4.0)
    }

    // A fixed camera follows the engine. The time-integrated rail phase scrolls sleepers.
    let trainX = 128.0+195.0*pct
    if !parked {
        for k in 0..<24 {
            let tie = (toDouble(k)-air/6.283185307)*38.0
            canvas.drawLine(x1:tie,y1:451.0,x2:tie-7.0,y2:456.0,color:withAlpha(gold,0.83),width:1.7)
        }
        for k in 0..<5 {
            let sx = trainX+315.0-dRem(air*45.35916+toDouble(k)*57.0,285.0)
            railStar(canvas,sx,398.0+14.0*dSin(toDouble(k)*2.1),1.5+toDouble(k%3),withAlpha(white,0.48))
        }
    }
    if force>0.01 {
        for j in 0..<4 {
            let y0 = 430.0+4.0*toDouble(j)
            canvas.drawLine(x1:trainX-58.0-13.0*toDouble(j),y1:y0,x2:trainX+24.0,y2:y0,color:withAlpha(flow,0.48*force),width:1.4)
        }
        canvas.drawRadialGlow(cx:trainX+364.0,cy:430.0,radius:48.0,innerColor:withAlpha(flow,force*0.5),outerColor:withAlpha(flow,0.0))
    }
    canvas.drawImage(name:"express",cx:trainX+219.0,cy:422.0,width:438.0,height:80.0)
    canvas.drawRadialGlow(cx:trainX+364.0,cy:430.0,radius:18.0+4.0*dSin(t*2.0),innerColor:withAlpha(gold,0.62),outerColor:withAlpha(gold,0.0))
    railStar(canvas,trainX+364.0,430.0,6.0,white)
    canvas.restore()

    canvas.save()
    canvas.clipOutKeepouts()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    if nav {
        canvas.fillLinearGradient(rect:DashRect(x:0.0,y:44.0,width:270.0,height:310.0),x1:0.0,y1:240.0,x2:0.0,y2:354.0,colors:[rgba(17.0,9.0,24.0),rgba(6.0,10.0,19.0,0.0)])
        routeEN(canvas,ctx,col)
        let navG = direct ? (signed >= 0.009 ? "+" : "") + fmt2(dAbs(signed)<0.009 ? 0.0 : signed) + " G" : "-- G"
        canvas.drawText(text:navG,x:224.0,y:84.0,size:14.0,weight:DashFontWeight.bold,color:flow,align:DashTextAlign.center,monoDigits:true,glowColor:pal.bgPrimary)
    } else {
        for j in 0..<25 {
            let a = 2.552+toDouble(j)*0.0491
            let lit = dClamp(part*25.0-(regen ? 24.0-toDouble(j) : toDouble(j)),0.0,1.0)
            if lit > 0.0001 {
                canvas.drawLine(x1:161.0+137.0*dCos(a),y1:206.0+137.0*dSin(a),x2:161.0+128.0*dCos(a),y2:206.0+128.0*dSin(a),color:withAlpha(tint,lit),width:4.1)
            }
        }
        if parked {
            canvas.drawText(text:direct ? "READY" : "NO BLE",x:79.0,y:302.0,size:16.0,weight:DashFontWeight.bold,color:direct ? pal.accentRegen : gold,align:DashTextAlign.center)
            canvas.drawText(text:clock.value,x:201.0,y:302.0,size:18.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,monoDigits:true)
        } else {
            for j in 0..<4 {
                let wave = DashPath()
                for k in 0..<29 {
                    let xx = 12.0*toDouble(k)
                    let h = dSin(xx*0.048+toDouble(j)*0.7+signG*air*2.0)*(3.6+10.0*force)
                    let yy = 300.0+h+toDouble(j)*1.93+dMax(0.0,xx-220.0)*(0.05*toDouble(j)-0.13)
                    if k == 0 || (xx >= 84.0 && xx <= 204.0) { wave.moveTo(xx,yy) } else { wave.lineTo(xx,yy) }
                }
                canvas.strokePath(path:wave,color:withAlpha(j == 2 ? white : flow,(j == 2 ? 0.66 : 0.38)+0.2*force),lineWidth:j == 2 ? 1.7 : 1.3)
            }
            let gs = (signed >= 0.009 ? "+" : "")+fmt2(dAbs(signed)<0.009 ? 0.0 : signed)+" G"
            canvas.drawText(text:gs,x:144.0,y:304.0,size:19.0,weight:DashFontWeight.bold,color:force < 0.04 ? mute : flow,align:DashTextAlign.center,monoDigits:true)
            railStar(canvas,93.0,304.0,4.0+force*2.0,flow)
            railStar(canvas,196.0,304.0,4.0+force*2.0,flow)
        }
    }
    if !nav {
        canvas.drawText(text:nightName(rider),x:121.0,y:77.0,size:rider == "2" ? 15.0 : (strLen(nightName(rider)) >= 8 ? 16.0 : 20.0),weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,kern:0.45)
    }
    if ctx.signals.hasVehicleGear {
        let gs = strLen(gear)>1 ? (nav ? 29.0 : 39.0) : (nav ? 41.0 : 54.0)
        canvas.drawText(text:gear,x:nav ? 295.0 : 225.0,y:85.0,size:gs,weight:DashFontWeight.heavy,color:col,align:DashTextAlign.center,glowColor:pal.bgPrimary)
    } else if !nav {
        railStar(canvas,229.0,86.0,16.0,gold)
        railStar(canvas,229.0,86.0,8.0,col)
    }
    let sp = strLen(speed)>2 ? (nav ? 87.0 : 105.0) : (nav ? 90.0 : 141.0)
    canvas.drawText(text:speed,x:nav ? 136.0 : 148.0,y:nav ? 260.0 : 191.0,size:sp,weight:DashFontWeight.heavy,color:white,align:DashTextAlign.center,monoDigits:true,glowColor:withAlpha(col,0.26),kern:-3.0)
    let ty = nav ? 315.0 : 268.0
    let readout = ctx.signals.hasPower ? (fmt0(w)+" W") : "-- W"
    canvas.drawText(text:"km/h",x:nav ? 74.0 : 83.0,y:ty,size:21.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center)
    let slash = nav ? 109.0 : 119.0
    canvas.drawLine(x1:slash+3.0,y1:ty-10.0,x2:slash-3.0,y2:ty+10.0,color:gold,width:1.5)
    canvas.drawText(text:readout,x:nav ? 179.0 : 190.0,y:ty,size:strLen(readout)>7 ? 19.0 : (strLen(readout)>6 ? 22.0 : 26.0),weight:DashFontWeight.bold,color:tint,align:DashTextAlign.center,monoDigits:true)
    let tires = hasPriorityTirePressure(ctx)
    // Keep the trip block stationary regardless of TPMS availability.
    let row = 354.0
    let stop = 389.0
    canvas.fillLinearGradient(rect:DashRect(x:0.0,y:row-16.0,width:270.0,height:stop-row+33.0),x1:0.0,y1:row-16.0,x2:0.0,y2:stop+17.0,colors:[rgba(6.0,10.0,19.0,0.0),rgba(6.0,10.0,19.0,0.75),rgba(6.0,10.0,19.0,0.73),rgba(6.0,10.0,19.0,0.0)])
    canvas.drawLine(x1:20.0,y1:row-15.0,x2:260.0,y2:row-15.0,color:withAlpha(gold,0.45),width:1.05)
    railStar(canvas,135.0,row-15.0,4.3,gold)
    let top = formatSingleMetric(kind:MetricKind.maxSpeed,ctx:ctx,pal:pal)
    nightStat(canvas,16.0,row,"TRIP",direct || s.usesVehicleTripDistance ? trip.value : "--","km")
    nightStat(canvas,145.0,row,"TIME",direct || s.usesVehicleRunningTime ? nightDuration(s.displayedTripDurationSec) : "--","")
    nightStat(canvas,16.0,stop,"MAX",direct ? top.value : "--","km/h")
    nightStat(canvas,145.0,stop,"AVG",direct ? avg.value : "--","km/h")
    // Represent only vehicle battery in the ring. Fall back to clock and source.
    let level = ctx.battery.percent ?? -1
    let charge = level >= 0 && level < 16 ? pal.accentDanger : gold
    if level >= 0 {
        let angle = 163.8+212.4*toDouble(level)/100.0
        if level > 0 {
            canvas.drawArc(cx:738.0,cy:346.0,radius:75.0,startDeg:163.8,endDeg:angle,color:charge,lineWidth:4.0)
        }
        railStar(canvas,738.0+75.0*dCos(angle*0.01745329252),346.0+75.0*dSin(angle*0.01745329252),7.0,white)
    }
    let main = level >= 0 ? ctx.battery.percentText : (ctx.battery.voltageText ?? clock.value)
    let sub = s.vehicleRangeKm != nil ? fmt1(s.vehicleRangeKm ?? 0.0)+" km" : (direct ? "BLE" : "NO BLE")
    let tm = s.weather.temperatureC
    let hasTemp = tm != nil
    let hasVolt = level >= 0 && ctx.battery.voltageText != nil
    let extra = hasVolt || hasTemp
    // Badge is tied only to the resolved battery channel. Weather remains labelled.
    let smart = s.batterySourceKind == BatterySourceKind.smartBMS
    if smart {
        canvas.drawText(text:"BMS",x:738.0,y:283.5,size:12.0,weight:DashFontWeight.bold,color:col,align:DashTextAlign.center,kern:1.1)
    }
    let size = strLen(main)>4 ? 28.0 : (strLen(main)>3 ? 32.0 : 36.0)
    canvas.drawText(text:main,x:738.0,y:extra ? (smart ? 308.0 : 305.0) : 315.0,size:size,weight:DashFontWeight.heavy,color:level >= 0 && level < 16 ? charge : white,align:DashTextAlign.center,monoDigits:true)
    canvas.drawText(text:sub,x:738.0,y:extra ? 334.0 : 348.0,size:strLen(sub)>7 ? 16.0 : 21.0,weight:DashFontWeight.bold,color:gold,align:DashTextAlign.center,monoDigits:true)
    let degrees = "AIR "+fmt0(tm ?? 0.0)+"°C"
    let voltsText = ctx.battery.voltageText ?? ""
    if hasVolt && hasTemp {
        canvas.drawText(text:voltsText,x:702.0,y:357.0,size:strLen(voltsText)>5 ? 13.5 : 15.0,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,monoDigits:true)
        canvas.drawLine(x1:731.0,y1:350.0,x2:731.0,y2:364.0,color:withAlpha(gold,0.66),width:1.1)
        canvas.drawText(text:degrees,x:768.0,y:357.0,size:strLen(degrees)>7 ? 12.5 : 14.0,weight:DashFontWeight.semibold,color:white,align:DashTextAlign.center,monoDigits:true)
    } else if extra {
        canvas.drawText(text:hasTemp ? degrees :  "VOLT "+voltsText,x:738.0,y:357.0,size:16.5,weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,monoDigits:true)
    }
    // The OEM cruise notification begins at y=404. Both wheel readings end above it.
    if tires {
        canvas.fillLinearGradient(rect:DashRect(x:625.0,y:370.0,width:223.0,height:38.0),x1:0.0,y1:370.0,x2:0.0,y2:408.0,colors:[rgba(5.0,8.0,17.0,0.0),rgba(5.0,8.0,17.0,0.78),rgba(5.0,8.0,17.0,0.76),rgba(5.0,8.0,17.0,0.0)])
        canvas.drawLine(x1:642.0,y1:375.0,x2:834.0,y2:375.0,color:withAlpha(gold,0.43),width:1.05)
        railStar(canvas,738.0,375.0,4.2,gold)
        drawTirePressureWidget(canvas:canvas,rect:DashRect(x:634.0,y:379.0,width:210.0,height:23.0),ctx:ctx,pal:pal,showFrame:false)
    }
    canvas.restore()
}
