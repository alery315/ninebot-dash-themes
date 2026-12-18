// @ninebot-theme
// id: edge_strike
// name: EDGE STRIKE
// author: Trailblazer
// entry: drawEdgeStrikeTheme
// reactive: true
// navigation: true
// mapBackdrop: false
// usesGear: true
// continuousDynamic: true
// Original mecha instruments for the 848 x 480 Ninebot display.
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

private func label(_ c:DashCanvas,_ word:String,_ x:Double,_ y:Double,_ size:Double,_ col:DashColor) {
    c.drawText(text:word,x:x,y:y,size:size,weight:DashFontWeight.heavy,color:col,align:DashTextAlign.center,monoDigits:true,glowColor:rgba(0.0,0.0,0.0,0.92))
}
private func flare(_ c:DashCanvas,_ x:Double,_ y:Double,_ r:Double,_ col:DashColor,_ a:Double) {
    c.drawRadialGlow(cx:x,cy:y,radius:r,innerColor:withAlpha(col,a),outerColor:withAlpha(col,0.0))
}
// Two opposing metal eyelids cover the emissive pixels baked into the artwork.
// Run on render time even when BLE acceleration and vehicle power are zero.
private func visorShutter(_ c:DashCanvas,_ x:Double,_ y:Double,_ dx:Double,_ dy:Double,_ height:Double,_ closed:Double,_ hue:DashColor) {
    if closed < 0.002 { return }
    let cover = rgba(6.0,9.0,16.0,1.0)
    let lip = withAlpha(hue,0.23)
    for n in 0..<2 {
        let dir = n == 0 ? -1.0 : 1.0
        let base = y+height*dir
        let seam = y+dir*(height*(1.0-closed)-0.65*closed)
        let p = DashPath()
        p.moveTo(x-dx*0.69,base+dy*0.69)
        p.lineTo(x+dx*0.69,base-dy*0.69)
        p.lineTo(x+dx,seam-dy)
        p.lineTo(x-dx,seam+dy)
        p.close()
        c.fillPath(path:p,color:cover)
        c.drawLine(x1:x-dx,y1:seam+dy,x2:x+dx,y2:seam-dy,color:lip,width:0.85)
    }
}

private func helmet(_ c:DashCanvas,_ unit:String,_ pulse:Double,_ drive:Double,_ load:Double,_ t:Double) {
    let hornet = unit == "0"
    let falcon = unit == "1"
    let side = unit == "2"
    let period = hornet ? 5.6 : (falcon ? 5.1 : (side ? 4.6 : 6.0))
    let cycle = dRem(t,period)
    let age = cycle-1.2
    let down = hornet ? 0.11 : (falcon ? 0.16 : (side ? 0.13 : 0.30))
    let pause = side ? 0.085 : 0.11
    let up = unit == "3" ? 0.23 : 0.16
    let stroke = dMin(age/down,1.0-(age-down-pause)/up)
    let second = hornet ? dMin((age-0.49)/0.10,(0.82-age)/0.15) : 0.0
    let u = dClamp(dMax(stroke,second),0.0,1.0)
    let closed = u*u*(3.0-2.0*u)
    let hue = hornet ? rgba(24.0,242.0,255.0) : (falcon ? rgba(47.0,177.0,255.0) : (side ? rgba(255.0,53.0,234.0) : rgba(255.0,32.0,22.0)))
    let energy = (1.0-closed)*dMin(1.0,0.26+0.23*pulse+0.40*drive+0.17*load)
    let y = hornet ? 178.0 : (falcon ? 175.0 : (side ? 174.0 : 179.5))
    for j in 0..<2 {
        if (!side && !hornet) || j == 0 {
            let sign = j == 0 ? -1.0 : 1.0
            let x = hornet ? 322.0 : (falcon ? 338.0+sign*20.0 : (side ? 465.0 : 481.0+sign*16.0))
            let dx = hornet ? -14.0 : (side ? 14.0 : (falcon ? 11.0 : 10.0)*sign)
            let dy = hornet ? 9.0 : (side ? 7.5 : (falcon ? 5.8 : 2.8))
            flare(c,x,y,8.0+5.0*drive,hue,energy*0.84)
            c.drawLine(x1:x-dx*0.66,y1:y+dy*0.66,x2:x+dx*0.66,y2:y-dy*0.66,color:withAlpha(hue,energy),width:2.7)
            c.drawLine(x1:x-dx*0.43,y1:y+dy*0.43,x2:x+dx*0.43,y2:y-dy*0.43,color:withAlpha(railPalette.textPrimary,energy),width:1.15)
            if drive > 0.3 {
                c.drawLine(x1:x,y1:y,x2:x+sign*drive*22.0,y2:y-0.8,color:withAlpha(hue,(1.0-closed)*(drive-0.3)*0.55),width:1.0)
            }
            visorShutter(c,x,y,dx,dy,hornet ? 8.5 : (unit == "3" ? 5.5 : 7.0),closed,hue)
        }
    }
}

private func edgeFX(_ c:DashCanvas,_ unit:String,_ col:DashColor,_ t:Double,_ phase:Double,_ load:Double,_ force:Double,_ intro:Double,_ reverse:Bool) {
    let pulse = 0.5+0.5*dSin(t*2.8)
    let kick = dMax(force,intro)
    let drive = dMin(1.0,0.55*load+0.75*kick)
    let white = railPalette.textPrimary
    let a = reverse ? 1.0-phase : phase
    helmet(c,unit,pulse,drive,load,t)
    flare(c,735.0,70.0,224.0,col,0.07+0.06*pulse)
    if unit == "0" {
        for j in 0..<22 {
            let i = toDouble(j)
            let f = dRem(a+i*0.618,1.0)
            let x = 185.0+140.0*dSin(i*7.2)*f
            let y = 437.0-(85.0+110.0*drive)*(0.5+0.45*dSin(i*3.76))*4.0*f*(1.0-f)
            let amp = (1.0-f)*(0.36+0.64*drive)
            c.drawLine(x1:x,y1:y,x2:x-7.0*dSin(i*7.2),y2:y+6.0,color:withAlpha(col,amp),width:2.0)
            if j < 8 {
                let u = 370.0+35.0*i-425.0*f
                let h = 35.0*i+300.0*f
                c.drawLine(x1:u,y1:h,x2:u-70.0,y2:h+50.0,color:withAlpha(col,drive*0.57*dSin(f*3.14159)),width:1.5)
            }
        }
        flare(c,198.0,425.0,76.0,col,0.14+0.5*kick)
        for j in 0..<6 {
            let x = 508.0+24.5*toDouble(j)
            let y = 394.0-14.0*toDouble(j)
            let path = DashPath()
            for n in 0..<6 {
                let angle = toDouble(n)*1.04719755
                let px = x+15.0*dCos(angle)
                let py = y+15.0*dSin(angle)
                if n == 0 { path.moveTo(px,py) } else { path.lineTo(px,py) }
            }
            path.close()
            c.strokePath(path:path,color:withAlpha(col,0.08+0.66*drive*dMax(0.0,1.0-dAbs(a*8.0-toDouble(j)-1.0))),lineWidth:1.7)
        }
    } else if unit == "1" {
        for j in 0..<2 {
            let side = j == 0 ? -1.0 : 1.0
            let x = 338.0+side*148.0
            flare(c,x,134.0,37.0,col,0.22+0.63*drive)
            for n in 0..<6 {
                let i = toDouble(n)
                let f = dRem(a+i*0.123,1.0)
                let u = x+side*f*(167.0+7.0*i)
                let y = 137.0+f*(i*44.0-92.0)
                let w = dSin(f*3.14159)*(0.26+0.73*drive)
                c.drawLine(x1:u,y1:y,x2:u-side*(12.0+38.0*drive),y2:y-(i*44.0-92.0)*0.12,color:withAlpha(col,w),width:1.7)
                flare(c,u,y,14.0,col,w)
                let beam = 333.0+side*(83.0+18.0*i)
                c.drawLine(x1:beam,y1:434.0-220.0*f,x2:beam,y2:432.0-220.0*f-46.0*load,color:withAlpha(col,w*0.58),width:1.5)
            }
            for j2 in 0..<3 {
                let blade = DashPath()
                let m = toDouble(j2)
                let start = x+side*(21.0+19.0*m)
                let length = 130.0+21.0*m
                let angle = 1.02-0.16*m+0.055*dSin(2.3*t+m*0.5)-0.20*kick
                let tx = start+side*length*dCos(angle)
                let ty = 148.0+length*dSin(angle)
                blade.moveTo(start,148.0)
                blade.lineTo(start+side*25.0,162.0)
                blade.lineTo(tx,ty)
                blade.lineTo(start+side*7.0,182.0)
                blade.close()
                c.fillPath(path:blade,color:rgba(24.0,78.0,162.0,0.43))
                c.drawLine(x1:start+side*25.0,y1:162.0,x2:tx,y2:ty,color:withAlpha(col,0.27+0.44*drive),width:1.65)
            }
            let p = DashPath()
            p.moveTo(x,134.0)
            p.lineTo(x+side*117.0,195.0)
            p.lineTo(x+side*(106.0+37.0*pulse+31.0*kick),248.0+58.0*drive)
            p.close()
            c.fillPath(path:p,color:withAlpha(col,0.06+0.15*drive))
        }
    } else if unit == "3" {
        // Keep Eclipse activation at 1500 W and 4000 W.
        let hot = load >= 0.40 ? 1.0 : (load >= 0.15 ? 0.53 : 0.12)
        let sun = load >= 0.40 && !reverse ? rgba(255.0,222.0,177.0) : col
        for j in 0..<38 {
            let i = toDouble(j)
            let angle = 2.61+i*0.108
            let r = 115.0+3.0*dSin(t*2.4+i)
            let x = 481.0+r*dCos(angle)
            let y = 137.0+r*dSin(angle)
            let v = 0.5+0.5*dSin(i*2.82+t*3.1)
            flare(c,x,y,11.0+v*13.0+12.0*drive,col,0.11+v*(0.15+0.31*hot))
            if hot > 0.9 && v > 0.44 {
                flare(c,x,y,10.0+6.0*v,sun,0.82*v)
            }
            let len = (6.0+22.0*v)*(drive+0.06)
            c.drawLine(x1:x,y1:y,x2:x+len*dCos(angle+0.22),y2:y+len*dSin(angle+0.22),color:withAlpha(sun,0.50*v*drive),width:1.4)
        }
        for j in 0..<2 {
            let h = j == 0 ? -1.0 : 1.0
            for n in 0..<8 {
                let i = toDouble(n)
                let f = dRem(a+0.132*i,1.0)
                let x = 493.0+h*(36.0+171.0*f)
                let y = 442.0-44.0*f+10.0*dSin(i*4.0)
                c.drawLine(x1:x,y1:y,x2:x+h*17.0,y2:y-7.0,color:withAlpha(col,drive*(1.0-f)),width:2.3)
            }
        }
        let radius = 116.0+54.0*a
        c.drawArc(cx:481.0,cy:137.0,radius:radius,startDeg:172.0,endDeg:372.0,color:withAlpha(sun,0.65*drive*dSin(a*3.14159)),lineWidth:2.0)
    } else {
        flare(c,80.0,105.0,64.0,col,0.38+0.61*drive)
        for j in 0..<21 {
            let i = toDouble(j)
            let f = dRem(a+i*0.618,1.0)
            let x = 78.0+f*(50.0+287.0*drive)+48.0*dSin(i*1.96)
            let y = 100.0+280.0*f
            let r = (5.0+8.0*drive)*(0.65+0.32*dCos(t*3.0+i))
            let z = t+i*2.35
            let p = DashPath()
            p.moveTo(x-r*dCos(z),y-r*dSin(z))
            p.lineTo(x-r*0.34*dSin(z),y+r*0.34*dCos(z))
            p.lineTo(x+r*dCos(z),y+r*dSin(z))
            p.lineTo(x+r*0.34*dSin(z),y-r*0.34*dCos(z))
            p.close()
            c.fillPath(path:p,color:withAlpha(j%3 == 1 ? white : col,(0.38+0.6*drive)*(1.0-f)))
        }
        for j in 0..<4 {
            let r = 289.0+toDouble(j)*6.0
            let start = 103.0+a*52.0
            c.drawArc(cx:304.0,cy:91.0,radius:r,startDeg:start,endDeg:start+43.0,color:withAlpha(col,drive*(0.70-toDouble(j)*0.16)*dSin(a*3.14159)),lineWidth:2.0)
        }
        railStar(c,80.0,105.0,11.0+25.0*kick,white)
    }
}
private func edgeBar(_ c:DashCanvas,_ x:Double,_ y:Double,_ width:Double,_ dy:Double,_ frac:Double,_ color:DashColor,_ count:Int) {
    let gap = width/toDouble(count)
    for j in 0..<count {
        let i = toDouble(j)
        let light = dClamp(frac*toDouble(count)-i,0.0,1.0)
        let u = x+i*gap
        let v = y+dy*i
        c.drawLine(x1:u,y1:v,x2:u+6.0,y2:v-12.0,color:light > 0.0 ? withAlpha(color,0.30+0.70*light) : rgba(184.0,190.0,206.0,0.26),width:dMin(5.6,gap*0.62))
    }
}
private func edgeBadge(_ c:DashCanvas,_ gear:String,_ x:Double,_ y:Double,_ col:DashColor) {
    let p = DashPath()
    p.moveTo(x-25.0,y-25.0)
    p.lineTo(x+33.0,y-25.0)
    p.lineTo(x+25.0,y+25.0)
    p.lineTo(x-33.0,y+25.0)
    p.close()
    c.fillPath(path:p,color:col)
    c.drawText(text:gear,x:x,y:y,size:strLen(gear)>1 ? 28.0 : 39.0,weight:DashFontWeight.heavy,color:rgba(6.0,9.0,16.0),align:DashTextAlign.center)
}
private func edgeName(_ c:DashCanvas,_ title:String,_ x:Double,_ y:Double,_ col:DashColor) {
    railStar(c,x-82.0,y,15.0,col)
    label(c,title,x,y,23.0,railPalette.textPrimary)
}
private func edgeSpeed(_ c:DashCanvas,_ speed:String,_ x:Double,_ y:Double,_ size:Double,_ col:DashColor) {
    c.drawText(text:speed,x:x,y:y,size:strLen(speed)>2 ? size*0.67 : size,weight:DashFontWeight.heavy,color:railPalette.textPrimary,align:DashTextAlign.center,monoDigits:true,glowColor:withAlpha(col,0.38),kern:-3.0)
}
func drawEdgeStrikeTheme(canvas: DashCanvas, powerFX: PowerFXState, reactiveFX: ReactiveThemeState, snapshot: TelemetrySnapshot) {
    let s = snapshot
    // Read per-dashboard history before the host refreshes the reactive channels.
    let priorSpeed = reactiveFX.deltaSpeedFrac
    let priorG = reactiveFX.warpSurge
    let priorLight = reactiveFX.warpPhase
    let holdLeft = reactiveFX.starPhase
    let priorAir = reactiveFX.ambientPhase
    let priorOrbit = reactiveFX.railPulsePhase
    let ctx = beginReactiveThemeFrame(themeKey:"edge_strike",canvas:canvas,state:reactiveFX,powerFX:powerFX,s:s)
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
    let force = intensity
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
    let gear = ctx.signals.hasVehicleGear ? ctx.fx.activeGearLabel : "--"
    let unit = gear == "S" ? "3" : (gear == "D" ? "1" : (gear == "X1" || gear == "x1" ? "2" : "0"))
    let col = unit == "3" ? rgba(255.0,68.0,58.0) : (unit == "1" ? rgba(103.0,225.0,255.0) : (unit == "2" ? rgba(231.0,159.0,255.0) : rgba(255.0,207.0,52.0)))
    let t = ctx.now
    let nav = ctx.signals.isNavActive
    let speed = direct ? dashboardSpeedText(s) : "--"
    // Reference scales only. Never cap the numeric telemetry readouts.
    let pct = dClamp(v/100.0,0.0,1.0)
    let w = s.vehiclePowerWatts ?? 0.0
    let regen = ctx.signals.hasPower && w < 0.0
    let part = !ctx.signals.hasPower ? 0.0 : dClamp(dAbs(w)/10000.0,0.0,1.0)
    let tint = regen ? pal.accentRegen : col
    let flow = regen ? pal.accentRegen : (signed < -0.010 ? rgba(187.0,164.0,255.0) : col)
    let shift = ctx.signals.hasVehicleGear && !ctx.fx.didSnap ? dClamp(ctx.fx.gearShiftElapsedSec/0.60,0.0,1.0) : 1.0
    let trip = formatSingleMetric(kind:MetricKind.tripDistance,ctx:ctx,pal:pal)
    let labelG = direct ? (signed >= 0.009 ? "+" : "")+fmt2(amp < 0.009 ? 0.0 : signed)+" G" : "-- G"
    let watts = ctx.signals.hasPower ? fmt0(w)+" W" : "-- W"
    let ws = strLen(watts)>7 ? 18.0 : (strLen(watts)>6 ? 21.0 : 24.0)
    let dist = direct || s.usesVehicleTripDistance ? trip.value+" KM" : "-- KM"
    let duration = direct || s.usesVehicleRunningTime ? nightDuration(s.displayedTripDurationSec) : "--"
    let level = ctx.battery.percent ?? -1
    let soc = level < 0 ? "--%" : ctx.battery.percentText
    let fraction = dClamp(toDouble(level)/100.0,0.0,1.0)
    let rangeText = s.vehicleRangeKm != nil ? fmt0(s.vehicleRangeKm ?? 0.0)+" KM" : "-- KM"
    let volt = ctx.battery.voltageText ?? "-- V"
    let danger = level >= 0 && level < 10
    let low = level >= 0 && level < 20
    let batteryColor = danger ? withAlpha(pal.accentDanger,0.85+0.15*dCos(t*2.7)) : (low ? pal.accentWarn : col)
    let title = unit == "0" ? "HORNET" : (unit == "1" ? "FALCON" : (unit == "2" ? "SHARD" : "ECLIPSE"))
    let intro = dSin(shift*3.14159265)*(v < 0.5 ? 1.0 : 0.48)
    let phase = air/6.283185307
    canvas.save()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    canvas.drawImage(name:"unit"+unit,cx:424.0,cy:240.0,width:848.0,height:480.0)
    edgeFX(canvas,unit,flow,t,phase,part,force,intro,regen || signed < -0.010)
    if shift < 1.0 {
        if unit == "3" {
            canvas.fillCircle(cx:481.0,cy:137.0,radius:155.0*(1.0-shift),color:rgba(5.0,1.0,4.0,0.70*intro))
            canvas.drawArc(cx:481.0,cy:137.0,radius:116.0+shift*55.0,startDeg:150.0,endDeg:372.0,color:withAlpha(col,intro),lineWidth:3.2)
        } else if unit == "2" {
            let cut = 820.0*shift
            canvas.drawLine(x1:cut+170.0,y1:44.0,x2:cut-218.0,y2:480.0,color:withAlpha(col,intro),width:4.0)
        } else if unit == "1" {
            for i in 0..<2 {
                let sx = i == 0 ? -1.0 : 1.0
                let x = 333.0+sx*327.0*shift
                canvas.drawLine(x1:x,y1:58.0,x2:333.0+sx*102.0*shift,y2:284.0,color:withAlpha(col,intro),width:4.0)
            }
        } else {
            for n in 0..<10 {
                let x = 227.0+shift*(toDouble(n)-4.5)*78.0
                let y = 420.0-306.0*shift+24.0*dSin(toDouble(n)*5.0)
                railStar(canvas,x,y,12.0*intro,col)
            }
        }
    }
    canvas.restore()
    canvas.save()
    canvas.clipOutKeepouts()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    if nav {
        canvas.fillRect(rect:DashRect(x:0.0,y:44.0,width:266.0,height:436.0),color:rgba(4.0,8.0,16.0,0.91))
        routeEN(canvas,ctx,col)
        edgeSpeed(canvas,speed,130.0,279.0,122.0,col)
        label(canvas,"KM/H",129.0,342.0,17.0,col)
        edgeBadge(canvas,gear,49.0,382.0,col)
        label(canvas,watts,169.0,371.0,ws,tint)
        edgeBar(canvas,102.0,403.0,134.0,0.0,part,tint,17)
        label(canvas,labelG,133.0,444.0,22.0,flow)
        label(canvas,soc,738.0,297.0,52.0,low ? batteryColor : white)
        label(canvas,rangeText,690.0,341.0,18.0,white)
        label(canvas,volt,788.0,341.0,18.0,batteryColor)
        edgeBar(canvas,652.0,370.0,173.0,0.0,fraction,batteryColor,22)
        label(canvas,dist,345.0,452.0,18.0,white)
        label(canvas,duration,528.0,452.0,18.0,white)
    } else if unit == "0" {
        edgeName(canvas,title,111.0,74.0,col)
        edgeSpeed(canvas,speed,510.0,164.0,174.0,col)
        label(canvas,"KM/H",570.0,252.0,19.0,col)
        edgeBadge(canvas,gear,410.0,273.0,col)
        label(canvas,watts,522.0,283.0,ws,tint)
        edgeBar(canvas,341.0,353.0,296.0,-1.2,part,tint,37)
        label(canvas,labelG,397.0,375.0,23.0,flow)
        for j in 0..<10 {
            let x = 35.0+18.0*toDouble(j)
            let y = j%2 == 0 ? 403.0 : 414.0
            let cell = DashPath()
            for n in 0..<6 {
                let angle = toDouble(n)*1.04719755
                let px = x+10.0*dCos(angle)
                let py = y+10.0*dSin(angle)
                if n == 0 { cell.moveTo(px,py) } else { cell.lineTo(px,py) }
            }
            cell.close()
            canvas.fillPath(path:cell,color:toDouble(j) < fraction*10.0 ? batteryColor : withAlpha(white,0.24))
        }
        label(canvas,soc,74.0,447.0,strLen(soc)>3 ? 35.0 : 44.0,low ? batteryColor : white)
        label(canvas,rangeText,183.0,438.0,18.0,white)
        label(canvas,volt,183.0,460.0,17.0,batteryColor)
        label(canvas,"TRIP",752.0,301.0,15.0,col)
        label(canvas,dist,752.0,327.0,21.0,white)
        label(canvas,"TIME",733.0,360.0,15.0,col)
        label(canvas,duration,733.0,386.0,21.0,white)
        edgeBar(canvas,459.0,81.0,161.0,0.0,pct,col,21)
    } else if unit == "1" {
        edgeName(canvas,title,111.0,79.0,col)
        edgeBadge(canvas,gear,57.0,155.0,col)
        edgeSpeed(canvas,speed,338.0,330.0,177.0,col)
        label(canvas,"KM/H",338.0,421.0,19.0,col)
        for j in 0..<17 {
            let i = toDouble(j)
            let y = 412.0-i*7.0
            let u = 144.0+i*4.15
            let hue = i < part*17.0 ? tint : withAlpha(white,0.24)
            canvas.drawLine(x1:338.0+u,y1:y,x2:354.0+u,y2:y-4.0,color:hue,width:4.2)
            canvas.drawLine(x1:338.0-u,y1:y,x2:322.0-u,y2:y-4.0,color:hue,width:4.2)
        }
        label(canvas,watts,55.0,304.0,strLen(watts)>6 ? 16.0 : 20.0,tint)
        edgeBar(canvas,18.0,343.0,92.0,0.0,pct,col,15)
        label(canvas,labelG,81.0,378.0,21.0,flow)
        label(canvas,"TRIP",68.0,416.0,15.0,col)
        label(canvas,dist,80.0,444.0,20.0,white)
        label(canvas,soc,648.0,304.0,strLen(soc)>3 ? 40.0 : 51.0,low ? batteryColor : white)
        label(canvas,rangeText,770.0,293.0,18.0,white)
        label(canvas,volt,770.0,319.0,18.0,batteryColor)
        edgeBar(canvas,590.0,351.0,225.0,0.0,fraction,batteryColor,27)
        label(canvas,duration,568.0,451.0,20.0,white)
    } else if unit == "3" {
        edgeName(canvas,title,117.0,77.0,col)
        canvas.drawArc(cx:168.0,cy:250.0,radius:128.0,startDeg:144.0,endDeg:396.0,color:withAlpha(col,0.45),lineWidth:1.2)
        for j in 0..<61 {
            let a = (144.0+4.2*toDouble(j))*0.01745329252
            let r = j%5 == 0 ? 133.0 : 141.0
            let hue = toDouble(j) <= pct*60.0 ? col : withAlpha(white,0.27)
            canvas.drawLine(x1:168.0+r*dCos(a),y1:250.0+r*dSin(a),x2:168.0+149.0*dCos(a),y2:250.0+149.0*dSin(a),color:hue,width:j%5 == 0 ? 3.6 : 2.0)
        }
        let end = 144.0+252.0*pct
        if pct > 0.0 {
            canvas.drawArc(cx:168.0,cy:250.0,radius:155.0,startDeg:144.0,endDeg:end,color:col,lineWidth:3.3)
            flare(canvas,168.0+155.0*dCos(end*0.01745329252),250.0+155.0*dSin(end*0.01745329252),20.0,col,0.92)
        }
        edgeSpeed(canvas,speed,166.0,232.0,160.0,col)
        label(canvas,"KM/H",166.0,316.0,18.0,col)
        edgeBadge(canvas,gear,166.0,360.0,col)
        label(canvas,watts,82.0,413.0,ws,tint)
        label(canvas,labelG,241.0,413.0,21.0,flow)
        edgeBar(canvas,27.0,448.0,259.0,0.0,part,tint,33)
        label(canvas,soc,735.0,303.0,strLen(soc)>3 ? 51.0 : 64.0,low ? batteryColor : white)
        edgeBar(canvas,656.0,353.0,157.0,0.0,fraction,batteryColor,21)
        label(canvas,rangeText,684.0,382.0,19.0,white)
        label(canvas,volt,785.0,382.0,19.0,batteryColor)
        label(canvas,dist,384.0,414.0,18.0,white)
        label(canvas,duration,559.0,414.0,18.0,white)
    } else {
        edgeName(canvas,title,154.0,253.0,col)
        edgeBadge(canvas,gear,579.0,148.0,col)
        label(canvas,watts,552.0,230.0,ws,tint)
        edgeBar(canvas,483.0,263.0,145.0,0.0,part,tint,19)
        for j in 0..<28 {
            let i = toDouble(j)
            canvas.drawLine(x1:312.0+i*6.0,y1:472.0-i*6.6,x2:329.0+i*6.0,y2:472.0-i*6.6,color:i < pct*28.0 ? col : withAlpha(white,0.26),width:4.0)
        }
        edgeSpeed(canvas,speed,596.0,342.0,156.0,col)
        label(canvas,"KM/H",768.0,384.0,18.0,col)
        label(canvas,labelG,510.0,443.0,21.0,flow)
        label(canvas,dist,775.0,294.0,16.0,white)
        label(canvas,duration,775.0,333.0,17.0,white)
        label(canvas,soc,79.0,353.0,strLen(soc)>3 ? 39.0 : 51.0,low ? batteryColor : white)
        label(canvas,rangeText,192.0,341.0,18.0,white)
        label(canvas,volt,192.0,370.0,18.0,batteryColor)
        edgeBar(canvas,24.0,410.0,249.0,0.0,fraction,batteryColor,22)
    }
    if hasPriorityTirePressure(ctx) {
        let x = nav || unit == "1" ? 610.0 : (unit == "2" ? 15.0 : 307.0)
        let y = nav || unit == "1" ? 376.0 : 441.0
        canvas.fillRect(rect:DashRect(x:x,y:y,width:226.0,height:26.0),color:rgba(4.0,6.0,12.0,0.65))
        drawTirePressureWidget(canvas:canvas,rect:DashRect(x:x,y:y,width:226.0,height:26.0),ctx:ctx,pal:pal,showFrame:false)
    }
    canvas.restore()
}
