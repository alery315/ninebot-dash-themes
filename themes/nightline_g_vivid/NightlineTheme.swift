// @ninebot-theme
// id: nightline_g_vivid
// name: NIGHTLINE G
// author: Trailblazer
// entry: drawNightlineTheme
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
    if id == "4" { return "BERTA III" }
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

private func nightHair(_ c:DashCanvas,_ rider:String,_ behind:Bool,_ wind:Double,_ air:Double,_ offset:Double) {
    c.save()
    c.translate(dx:282.0,dy:44.0+offset)
    let lead = 0.83*wind+0.17*dSin(air+0.53)
    let lag = 0.79*wind+0.21*dSin(air-0.67)
    if rider == "0" {
        c.translate(dx:7.0,dy:-20.0)
        c.scale(sx:0.358,sy:0.358)
        let u = 23.0*lead+6.0*dSin(2.0*air+0.8)
        let v = 24.0*lag
        if behind {
            hairLock(c,638.0,505.0,755.0,490.0,996.0+u,638.0,1048.0,457.0+u,32.0,rgba(60.0,23.0,60.0,0.54))
            hairLock(c,663.0,502.0,857.0,501.0,974.0+v*0.8,632.0,1045.0,481.0+v,8.0,rgba(167.0,69.0,121.0,0.7))
            hairLock(c,654.0,534.0,771.0,481.0,936.0-u,583.0,1049.0,443.0+u,4.0,rgba(225.0,123.0,162.0,0.63))
            hairLock(c,186.0,367.0,145.0,540.0,284.0+v,626.0,112.0,720.0+v,-17.0,rgba(88.0,35.0,65.0))
        } else {
            hairLock(c,579.0,327.0,661.0,366.0,656.0+u,502.0,590.0+u*0.52,547.0,9.0,rgba(52.0,19.0,40.0))
            hairLock(c,183.0,271.0,147.0,403.0,73.0+v,502.0,178.0-v*0.25,601.0,-9.0,rgba(65.0,20.0,50.0))
            hairLock(c,212.0,223.0,51.0,426.0,129.0+u,548.0,198.0,590.0+u*0.5,6.0,rgba(72.0,20.0,43.0))
            hairLock(c,635.0,492.0,771.0,421.0+u,878.0-u*0.6,572.0+u,949.0+u,528.0+u*0.7,-7.0,rgba(154.0,71.0,125.0))
            hairLock(c,679.0,498.0,797.0,434.0+v,792.0+v,582.0+v,904.0,551.0+v,3.0,rgba(243.0,145.0,179.0))
            hairLock(c,252.0,516.0,375.0,631.0,270.0+v,772.0,212.0+v*0.68,838.0,10.0,rgba(80.0,33.0,61.0))
            hairLock(c,492.0,557.0,421.0,692.0,302.0+u,699.0+u,234.0+u,706.0+u,5.0,rgba(89.0,30.0,57.0))
        }
    } else if rider == "2" {
        c.translate(dx:-17.340,dy:-90.620)
        c.scale(sx:0.77,sy:0.77)
        hairLock(c,187.0,163.0,240.0,198.0,228.0+6.25*lead,290.0,190.0+9.75*lead,322.0-2.25*lead,3.0,rgba(250.0,231.0,182.0))
        hairLock(c,300.0,198.0,347.0,247.0,298.0+6.25*lag,363.0,359.0+9.75*lag,409.0-2.25*lag,-3.75,rgba(249.0,229.0,194.0))
        hairLock(c,139.0,223.0,94.0,264.0,79.0+6.25*wind,304.0,95.0+9.75*wind,378.0-2.25*wind,-3.0,rgba(246.0,237.0,217.0))
    } else if rider == "3" {
        c.translate(dx:-9.478,dy:-136.888)
        c.scale(sx:0.766,sy:0.766)
        hairLock(c,175.0,249.0,97.0,355.0,199.0+6.25*lead,487.0,87.0+9.75*lead,522.0-2.25*lead,-5.25,rgba(196.0,193.0,233.0))
        hairLock(c,243.0,204.0,325.0,244.0,401.0+6.25*lag,304.0,345.0+9.75*lag,363.0-2.25*lag,3.75,rgba(238.0,230.0,255.0))
        hairLock(c,254.0,264.0,278.0,298.0,269.0+6.25*wind,360.0,222.0+9.75*wind,415.0-2.25*wind,2.25,rgba(203.0,191.0,224.0))
    } else if rider == "4" {
        c.translate(dx:-87.304,dy:-94.320)
        c.scale(sx:0.772,sy:0.772)
        hairLock(c,329.0,167.0,380.0,224.0,340.0+6.25*lead,286.0,383.0+9.75*lead,369.0-2.25*lead,3.0,rgba(120.0,104.0,175.0))
        hairLock(c,301.0,203.0,220.0,333.0,344.0+6.25*lag,457.0,260.0+9.75*lag,492.0-2.25*lag,-6.0,rgba(135.0,141.0,203.0))
        hairLock(c,396.0,164.0,430.0,151.0,493.0+6.25*wind,302.0,541.0+9.75*wind,281.0-2.25*wind,3.75,rgba(171.0,184.0,243.0))
    }
    c.restore()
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
    if gear == "S" { return rgba(109.0,237.0,255.0) }
    if gear == "X1" || gear == "x1" { return rgba(188.0,155.0,255.0) }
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
    c.clipRect(rect:DashRect(x:249.0,y:44.0,width:393.0,height:369.0))
    c.drawRadialGlow(cx:452.0,cy:221.0,radius:222.0,innerColor:withAlpha(u,force*0.45),outerColor:withAlpha(u,0.0))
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
private func fluxMantle(_ c:DashCanvas, _ u:DashColor, _ force:Double, _ sign:Double, _ phase:Double, _ rider:String, _ pos:Double) {
    let a = dMin(1.0,force)
    c.save()
    c.clipRect(rect:DashRect(x:271.0,y:47.0,width:370.0,height:368.0))
    if rider == "0" {
        for k in 0..<6 {
            let j = toDouble(k)
            let y = 196.0+j*5.0+pos
            let lift = (sign > 0.0 ? 1.0 : -0.24)*force*(56.0-6.0*j)
            let q = 16.0*dSin(phase+1.4*j)+9.0*dSin(2.0*phase)
            let tail = y+19.0+q-lift*1.4
            let path = DashPath()
            path.moveTo(517.0+2.0*j,y)
            path.quadTo(605.0,y+33.0-lift*0.3+q*0.2,645.0,tail)
            path.quadTo(603.0,y+41.0-lift*0.3+q*0.2,517.0+2.0*j,y)
            c.fillPath(path:path,color:rgba(53.0,20.0,46.0,0.62+a*0.32))
            c.strokePath(path:path,color:withAlpha(u,0.26+a*0.49),lineWidth:1.0)
        }
    }
    if force > 0.01 {
        for k in 0..<5 {
            let n = toDouble(k)
            let p = DashPath()
            p.moveTo(276.0,329.0+8.0*n)
            p.quadTo(471.0,447.0-12.0*n,646.0,242.0+19.0*n-53.0*force)
            c.strokePath(path:p,color:withAlpha(k == 2 ? railPalette.textPrimary : u,a*(k == 2 ? 0.8 : 0.45)),lineWidth:k == 2 ? 1.9 : 1.2)
        }
        for k in 0..<15 {
            let n = toDouble(k)
            let age = dRem(n*0.618+phase/6.283185307,1.0)
            let d = sign < 0.0 ? 1.0-age : age
            let x = 467.0+dCos(2.4*n)*128.0*d
            let y = 362.0-99.0*d*(0.45+0.52*dSin(7.0*n))
            let vis = a*dSin(3.14159265*age)
            railStar(c,x,y,2.0+3.0*vis,withAlpha(railPalette.textPrimary,vis))
            c.drawRadialGlow(cx:x,cy:y,radius:8.0,innerColor:withAlpha(u,vis*0.63),outerColor:withAlpha(u,0.0))
        }
    }
    c.restore()
}

func drawNightlineTheme(canvas: DashCanvas, powerFX: PowerFXState, reactiveFX: ReactiveThemeState, snapshot: TelemetrySnapshot) {
    let s = snapshot
    // Read per-dashboard history before the host refreshes the reactive channels.
    let priorSpeed = reactiveFX.deltaSpeedFrac
    let priorG = reactiveFX.warpSurge
    let priorLight = reactiveFX.warpPhase
    let holdLeft = reactiveFX.starPhase
    let priorAir = reactiveFX.ambientPhase
    let priorOrbit = reactiveFX.railPulsePhase
    let ctx = beginReactiveThemeFrame(themeKey:"nightline_g_vivid",canvas:canvas,state:reactiveFX,powerFX:powerFX,s:s)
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
    canvas.drawImage(name:"engraving",cx:424.0,cy:240.0,width:848.0,height:480.0)
    canvas.drawRadialGlow(cx:456.0,cy:193.0,radius:268.0,innerColor:withAlpha(col,0.127+0.025*dSin(t)),outerColor:withAlpha(col,0.0))

    starTrails(canvas,flow,force,signG,air/6.283185307,orbit)
    // The orrery is behind the hat and shoulders. Keep all readouts outside native UI.
    let end = 147.6+244.8*pct
    if pct > 0.001 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:186.0,startDeg:147.6,endDeg:end,color:flow,lineWidth:4.2)
    }
    let x = 452.0+186.0*dCos(end*0.01745329252)
    let y = 246.0+186.0*dSin(end*0.01745329252)
    canvas.drawRadialGlow(cx:x,cy:y,radius:20.0,innerColor:col,outerColor:withAlpha(col,0.0))
    railStar(canvas,x,y,12.0,white)
    for i in 0..<8 {
        let edge = orbit+toDouble(i)*0.785398
        let r = 203.0+9.0*dSin(toDouble(i))
        let sparkX = 452.0+r*dCos(edge)
        let sparkY = 246.0+r*dSin(edge)
        canvas.drawRadialGlow(cx:sparkX,cy:sparkY,radius:9.0,innerColor:withAlpha(col,0.61),outerColor:withAlpha(col,0.0))
        railStar(canvas,sparkX,sparkY,4.0,white)
    }
    let wind = dClamp(dSin(air)*(0.9-0.35*force)+0.57*intensity*signG,-1.0,1.0)
    let breath = 1.85*dSin(t*1.78)
    let approach = (1.0-shift)*(1.0-shift)*10.0
    let pos = breath+approach
    if rider == "0" { nightHair(canvas,rider,true,wind,air,pos) }
    canvas.drawImage(name:"body"+rider,cx:476.0,cy:250.0+pos,width:388.0,height:412.0)
    nightHair(canvas,rider,false,wind,air,pos)
    let period = dRem(t,8.0)
    let blink = period < 4.0 ? dAbs(period-1.33) : dAbs(period-5.78)
    if blink < 0.17 {
        let eyelid = blink < 0.079 ? "2" : "1"
        canvas.drawImage(name:"lid"+rider+"f"+eyelid,cx:447.0,cy:187.0+pos,width:204.0,height:110.0)
    }
    fluxMantle(canvas,flow,force,signG,air,rider,pos)
    if rider == "0" {
        railStar(canvas,422.0,121.0+pos,6.0+3.0*dSin(t*2.0),withAlpha(white,0.61))
    }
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
    silk(canvas,style,col,t,shift,part,regen)
    canvas.restore()
    if shift < 1.0 {
        canvas.drawArc(cx:452.0,cy:246.0,radius:195.0,startDeg:117.0+180.0*shift,endDeg:117.0+333.0*shift,color:withAlpha(white,dSin(shift*3.14159)),lineWidth:4.0)
    }

    // A fixed camera follows the engine. The time-integrated rail phase scrolls sleepers.
    let trainX = 128.0+195.0*pct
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
        canvas.drawText(text:nightName(rider),x:126.0,y:77.0,size:rider == "2" ? 15.0 : (strLen(nightName(rider)) >= 8 ? 16.0 : 20.0),weight:DashFontWeight.bold,color:white,align:DashTextAlign.center,kern:0.45)
    }
    if ctx.signals.hasVehicleGear {
        let gs = strLen(gear)>1 ? (nav ? 29.0 : 39.0) : (nav ? 41.0 : 54.0)
        canvas.drawText(text:gear,x:nav ? 295.0 : 231.0,y:85.0,size:gs,weight:DashFontWeight.heavy,color:col,align:DashTextAlign.center,glowColor:pal.bgPrimary)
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
