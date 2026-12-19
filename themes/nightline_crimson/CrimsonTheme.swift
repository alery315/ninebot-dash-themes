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
    if gear == "E" { return "2" }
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
        c.drawText(text:unit,x:x+(wide ? 89.0 : 83.0),y:y+1.0,size:12.0,weight:DashFontWeight.semibold,color:rgba(212.0,202.0,218.0),align:DashTextAlign.left)
    }
}

private func ribbonColor(_ gear: String) -> DashColor {
    if gear == "E" { return rgba(109.0,229.0,205.0) }
    if gear == "S" { return rgba(255.0,62.0,66.0) }
    if gear == "X1" || gear == "x1" { return rgba(255.0,162.0,55.0) }
    return rgba(255.0,120.0,180.0)
}

private func crimsonGlow(_ c:DashCanvas,_ x:Double,_ y:Double,_ r:Double,_ color:DashColor,_ a:Double) {
    c.drawRadialGlow(cx:x,cy:y,radius:r,innerColor:withAlpha(color,a),outerColor:withAlpha(color,0.0))
}

// Coordinates are relative to the cropped art. The masks and effects move together.
// Every node uses the native 848 x 480 layout. Dynamic light stays behind digits.
private func tag(_ c:DashCanvas,_ value:String,_ x:Double,_ y:Double,_ size:Double,_ color:DashColor) {
    c.drawText(text:value,x:x,y:y,size:size,weight:DashFontWeight.heavy,color:color,align:DashTextAlign.center,monoDigits:true,glowColor:rgba(4.0,4.0,8.0,0.94))
}

private func racing(_ c:DashCanvas,_ valid:Bool,_ v:Double,_ x:Double,_ y:Double,_ height:Double,_ angle:Double,_ mech:Bool) {
    if !valid {
        tag(c,"--",x,y,height*0.79,railPalette.textSecondary)
        return
    }
    let value = toDouble(roundInt(v))
    if value >= 1000.0 {
        tag(c,fmt0(value),x,y,height*0.49,railPalette.textPrimary)
        return
    }
    let digits = value < 10.0 ? 1 : (value < 100.0 ? 2 : 3)
    let h = digits == 3 ? height*0.72 : height
    let key = mech ? "mech" : "race"
    for j in 0..<3 {
        if j < digits {
            let rank = digits-j
            let base = rank == 1 ? 1.0 : (rank == 2 ? 10.0 : 100.0)
            let unit = value-dRem(value,base)
            let num = fmt0(dRem(unit/base,10.0))
            let dx = (toDouble(j)-toDouble(digits-1)*0.5)*h*0.86
            c.drawImage(name:key+num,cx:x+dx,cy:y+dx*angle*0.01745,width:h,height:h,rotationDeg:angle)
        }
    }
}

private func edgeStrip(_ c:DashCanvas,_ x:Double,_ y:Double,_ width:Double,_ slope:Double,_ n:Int,_ part:Double,_ hue:DashColor,_ h:Double) {
    for i in 0..<n {
        let j = toDouble(i)
        let step = width/toDouble(n)
        let lit = dClamp(part*toDouble(n)-j,0.0,1.0)
        let u = x+j*step
        let v = y+slope*j
        c.drawLine(x1:u,y1:v,x2:u+h*0.47,y2:v-h,color:lit > 0.0 ? withAlpha(hue,0.38+0.62*lit) : withAlpha(hue,0.19),width:step*0.63)
    }
}

// Keep the eyes at x=470. Fit the portrait from [300,640] into
// [320,620], giving the spare space to the two instrument backgrounds.
private func kafkaX(_ x:Double) -> Double {
    if x < 300.0 { return x*320.0/300.0 }
    if x > 640.0 { return 620.0+(x-640.0)*228.0/208.0 }
    return 470.0+(x-470.0)*300.0/340.0
}

private func sceneArt(_ c:DashCanvas,_ id:String,_ opacity:Double) {
    if id != "0" {
        c.drawImage(name:"art"+id,cx:424.0,cy:240.0,width:848.0,height:480.0,alpha:opacity)
        return
    }
    // Each clip reuses the same texture. Keep HUD text outside the transform.
    for band in 0..<3 {
        let a = band == 0 ? 0.0 : (band == 1 ? 300.0 : 640.0)
        let b = band == 0 ? 300.0 : (band == 1 ? 640.0 : 848.0)
        let left = kafkaX(a)
        let width = kafkaX(b)-left
        let ratio = width/(b-a)
        c.save()
        c.clipRect(rect:DashRect(x:left,y:0.0,width:width,height:480.0))
        c.drawImage(name:"art0",cx:left+(424.0-a)*ratio,cy:249.0,width:848.0*ratio,height:525.42,alpha:opacity)
        c.restore()
    }
}

private func unleashed(_ c:DashCanvas,_ id:String,_ t:Double,_ phase:Double,_ orbit:Double,_ power:Double,_ capacity:Double,_ rateV:Double,_ load:Double,_ intro:Double,_ rev:Bool,_ col:DashColor,_ tint:DashColor) {
    let white = railPalette.textPrimary
    let gold = rgba(255.0,215.0,142.0)
    let pulse = 0.5+0.5*dCos(2.43*t)
    let wind = dSin(phase)*4.0
    let drive = dMin(1.0,0.67*power+0.75*load+intro)
    let f = rev ? 1.0-phase/6.283185307 : phase/6.283185307
    crimsonGlow(c,728.0,120.0,230.0,col,0.045+0.05*pulse)
    if id == "0" {
        c.save()
        c.translate(dx:470.0*(1.0-300.0/340.0),dy:0.0)
        c.scale(sx:300.0/340.0,sy:1.0)
        hairLock(c,512.0,118.0,550.0,66.0,633.0+wind,187.0,711.0,121.0+wind*2.0,2.0,rgba(191.0,72.0,117.0,0.64))
        hairLock(c,393.0,165.0,353.0,205.0,306.0,84.0+wind,346.0,63.0+wind,-2.0,rgba(153.0,52.0,95.0,0.72))
        c.restore()
        // Anchors follow the glove. The speed itself never moves.
        for j in 0..<4 {
            let i = toDouble(j)
            let x = kafkaX(j == 0 ? 104.0 : (j == 1 ? 162.0 : (j == 2 ? 219.0 : 265.0)))
            let y = j == 0 ? 226.0 : 211.0
            let tx = kafkaX(j == 0 ? 193.0 : 230.0)
            let ty = j == 0 ? 139.0 : 125.0
            let p = dRem(f+0.25*i,1.0)
            let curve = (5.0-4.2*drive)*dSin(t*2.4+i)
            let thread = DashPath()
            thread.moveTo(tx,ty)
            thread.quadTo((x+tx)*0.5+curve,(y+ty)*0.5,x,y)
            c.strokePath(path:thread,color:withAlpha(tint,0.36+drive*0.62),lineWidth:1.2)
            let sx = tx+(x-tx)*p+2.0*curve*p*(1.0-p)
            let sy = ty+(y-ty)*p
            crimsonGlow(c,sx,sy,11.0,tint,0.35+0.55*drive)
            railStar(c,sx,sy,2.0+drive*2.8,white)
            railStar(c,x,y,7.0+2.0*pulse,col)
            railStar(c,x,y,3.2,white)
        }
        let bx = kafkaX(324.0+36.0*dSin(t*0.84))
        let by = 330.0+15.0*dSin(t*1.63)
        for j in 0..<2 {
            let wing = DashPath()
            let w = (j == 0 ? -1.0 : 1.0)*(9.5+5.5*dSin(t*9.5))
            wing.moveTo(bx,by)
            wing.quadTo(bx+w*0.2,by-9.0,bx+w,by-11.0)
            wing.quadTo(bx+w,by-3.0,bx+w*0.45,by)
            wing.quadTo(bx+w,by+7.0,bx,by)
            c.fillPath(path:wing,color:withAlpha(col,0.8))
            c.strokePath(path:wing,color:white,lineWidth:0.8)
        }
        crimsonGlow(c,bx,by,17.0,col,0.53)
        crimsonGlow(c,58.0,167.0,23.0,col,pulse*0.62)
        let u = kafkaX(247.0+404.0*f)
        let h = 360.0+30.0*dSin(f*2.15)
        crimsonGlow(c,u,h,17.0,tint,0.36+0.53*drive)
        railStar(c,u,h,3.0+drive*3.0,white)
    } else if id == "2" {
        hairLock(c,130.0,181.0,93.0,158.0,52.0,248.0+wind,8.0,209.0+wind*2.2,2.2,rgba(240.0,215.0,177.0,0.88))
        hairLock(c,211.0,246.0,238.0,215.0,269.0,310.0,313.0+wind,313.0+wind,-2.6,rgba(255.0,243.0,210.0,0.74))
        crimsonGlow(c,582.0,120.0,14.0,col,0.2+0.38*pulse+0.38*drive)
        for j in 0..<12 {
            let p = dRem(f+toDouble(j)/12.0,1.0)
            let x = 304.0+274.0*p
            let y = 163.0-92.0*dSin(p*2.88)-15.0*p
            crimsonGlow(c,x,y,14.0,col,0.1+drive*0.48*dSin(p*3.14159))
        }
        for n in 0..<3 {
            let p = dRem(f+toDouble(n)/3.0,1.0)
            let x = 281.0+283.0*p
            let y = 404.0-8.0*p-44.0*p*p
            crimsonGlow(c,x,y,19.0,tint,0.29+0.69*drive)
            railStar(c,x,y,4.0+drive*4.0,white)
        }
        let a = orbit*4.0
        railStar(c,94.0+61.0*dCos(a),395.0+59.0*dSin(a),5.5,gold)
    } else if id == "3" {
        hairLock(c,162.0,229.0,115.0,243.0,73.0,176.0+wind,1.0,218.0+wind*1.9,3.0,rgba(255.0,220.0,209.0,0.71))
        hairLock(c,187.0,254.0,121.0,224.0,42.0,324.0+wind,10.0,301.0+wind,-2.2,rgba(232.0,201.0,200.0,0.86))
        crimsonGlow(c,45.0,155.0,16.0+11.0*drive,col,0.25+0.28*pulse+0.39*drive)
        crimsonGlow(c,127.0,104.0,13.0,col,0.18+0.56*pulse)
        crimsonGlow(c,230.0,363.0,18.0+16.0*drive,tint,0.25+0.66*drive)
        crimsonGlow(c,469.0,334.0,121.0,tint,0.08+0.32*drive)
        for i in 0..<13 {
            let j = toDouble(i)
            let p = dRem(f+j*0.618,1.0)
            let x = 177.0-190.0*p+27.0*dSin(j*3.9)
            let y = 385.0+78.0*p-j*6.5
            let len = 7.0+33.0*drive
            c.drawLine(x1:x,y1:y,x2:x-len,y2:y+0.43*len,color:withAlpha(tint,(0.18+drive*0.77)*dSin(p*3.14159)),width:1.25)
        }
        for i in 0..<2 {
            let sign = i == 0 ? -1.0 : 1.0
            let x = 469.0+sign*(34.0+112.0*f)
            crimsonGlow(c,x,118.0+f*f*38.0,27.0,tint,0.75*drive*dSin(f*3.14159))
        }
    } else {
        hairLock(c,435.0,146.0,354.0,182.0,222.0,94.0+wind,111.0,154.0+wind*2.3,2.0,rgba(252.0,215.0,195.0,0.77))
        hairLock(c,402.0,216.0,317.0,227.0,285.0,91.0+wind,145.0,185.0+wind*1.4,-2.0,rgba(229.0,187.0,175.0,0.62))
        let angle = 223.0+160.0*f
        c.drawArc(cx:538.0,cy:159.0,radius:86.0,startDeg:angle-12.0,endDeg:angle,color:withAlpha(col,0.7*drive),lineWidth:1.65)
        for j in 0..<2 {
            let p = dRem(f+toDouble(j)*0.5,1.0)
            let x = 352.0+282.0*p
            let y = 328.0-79.0*p-25.0*p*p
            let hot = (0.42+0.56*drive)*dSin(p*3.14159)
            crimsonGlow(c,x,y,13.0+20.0*drive,tint,hot)
            c.drawLine(x1:x,y1:y,x2:x-27.0,y2:y+8.0+p*5.0,color:withAlpha(white,hot),width:1.5)
            railStar(c,x,y,3.0+6.0*drive,withAlpha(white,hot))
        }
        for j in 0..<6 {
            let n = toDouble(j)
            let p = dRem(t*0.154+0.618*n,1.0)
            let x = 614.0-351.0*p+12.0*dSin(t+n)
            let y = 163.0+199.0*p+53.0*dSin(n*3.74)
            let leaf = DashPath()
            leaf.moveTo(x,y)
            leaf.quadTo(x-9.0,y-5.0,x-13.0,y+6.0*dCos(t+n))
            leaf.quadTo(x-6.0,y+4.0,x,y)
            c.fillPath(path:leaf,color:withAlpha(col,0.55*dSin(3.14159*p)))
        }
    }
    // Speed controls the moving highlight, independently of the power indicators.
    if id == "0" {
        let r = kafkaX(654.0+165.0*capacity)
        let h = 302.0-34.0*(1.0-dAbs(2.0*capacity-1.0))
        if capacity > 0.0 {
            c.drawLine(x1:kafkaX(656.0),y1:302.0,x2:dMin(kafkaX(736.0),r),y2:capacity < 0.5 ? h : 268.0,color:col,width:2.1)
            if capacity > 0.5 { c.drawLine(x1:kafkaX(736.0),y1:268.0,x2:r,y2:h,color:col,width:2.1) }
            railStar(c,r,h,4.0+2.5*pulse,white)
        }
        for j in 0..<4 {
            let p = dRem(f+toDouble(j)/4.0,1.0)
            let x = kafkaX(246.0+400.0*p)
            let h = 359.0+30.0*dSin(p*2.1)
            railStar(c,x,h,1.5+3.0*rateV,withAlpha(tint,0.55+rateV*0.4))
        }
    } else if id == "2" {
        let p = 3.62-3.06*f
        let x = 453.0+155.0*dCos(p)
        let y = 216.0+150.0*dSin(p)
        crimsonGlow(c,x,y,18.0,col,(rateV*0.68+0.23)*dSin(f*3.14159))
        railStar(c,x,y,2.5+rateV*4.5,withAlpha(white,dSin(f*3.14159)))
    } else if id == "3" {
        for i in 0..<2 {
            let side = i == 0 ? -1.0 : 1.0
            let x = 465.0+side*(56.0+98.0*f)
            let y = 311.0-23.0*f*f
            let hot = (0.18+drive*0.79)*dSin(f*3.14159)
            c.drawLine(x1:x,y1:y,x2:x-side*28.0,y2:y+6.0*f,color:withAlpha(tint,hot),width:2.4)
            crimsonGlow(c,x,y,20.0,tint,hot)
        }
        let a = dRem(t*0.32,1.0)
        let x = 83.0+156.0*a
        let y = 377.0-70.0*dSin(a*1.8)
        crimsonGlow(c,x,y,18.0,col,dSin(a*3.14159)*(0.20+0.64*drive))
    } else {
        for i in 0..<3 {
            let p = dRem(f+toDouble(i)/3.0,1.0)
            let x = 12.0+197.0*p
            let y = 420.0-60.0*p
            let h = (0.39+0.55*rateV)*dSin(p*3.14159)
            crimsonGlow(c,x,y,16.0+drive*8.0,tint,h)
            railStar(c,x,y,2.3+drive*4.5,withAlpha(white,h))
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
    let ink = rgba(6.0,12.0,26.0,1.0)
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

private func blinkValue(_ t:Double) -> Double {
    let age = dRem(t,8.0)
    return age < 4.0 ? dAbs(age-1.33) : dAbs(age-5.78)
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

    // Reference scales only. Never cap the numeric telemetry readouts.
    let pct = dClamp(v/100.0,0.0,1.0)
    let w = s.vehiclePowerWatts ?? 0.0
    let regen = ctx.signals.hasPower && w < 0.0
    let part = !ctx.signals.hasPower ? 0.0 : dClamp(dAbs(w)/10000.0,0.0,1.0)
    let tint = regen ? pal.accentRegen : col
    let flow = regen ? pal.accentRegen : (signed < -0.010 ? rgba(187.0,164.0,255.0) : col)
    let shift = ctx.signals.hasVehicleGear && !ctx.fx.didSnap ? dClamp(ctx.fx.gearShiftElapsedSec/0.53333333,0.0,1.0) : 1.0
    let trip = formatSingleMetric(kind:MetricKind.tripDistance,ctx:ctx,pal:pal)
    let avg = formatSingleMetric(kind:MetricKind.avgSpeed,ctx:ctx,pal:pal)

    let parked = v < 0.5
    let id = nightPassenger(gear)
    let old = nightPassenger(ctx.fx.previousGearLabel)
    let intro = dSin(shift*3.14159265)*(parked ? 0.92 : 0.55)
    let level = ctx.battery.percent ?? -1
    let soc = level >= 0 ? ctx.battery.percentText : "--%"
    let capacity = dClamp(toDouble(level)/100.0,0.0,1.0)
    let bat = level < 0 ? mute : (level < 10 ? withAlpha(pal.accentDanger,0.88+0.12*dSin(t*2.0)) : (level < 20 ? pal.accentWarn : white))
    let rangeText = s.vehicleRangeKm != nil ? fmt0(s.vehicleRangeKm ?? 0.0)+" KM" : "-- KM"
    let volt = ctx.battery.voltageText ?? "-- V"
    let smart = s.batterySourceKind == BatterySourceKind.smartBMS
    let temp = s.weather.temperatureC
    let watts = ctx.signals.hasPower ? fmt0(w)+" W" : "-- W"
    let gText = direct ? (signed >= 0.009 ? "+" : "")+fmt2(amp < 0.009 ? 0.0 : signed)+" G" : "-- G"
    let gs = gear == "" ? "--" : gear
    let ws = strLen(watts)>7 ? 17.0 : (strLen(watts)>6 ? 20.0 : 23.0)
    let top = formatSingleMetric(kind:MetricKind.maxSpeed,ctx:ctx,pal:pal)
    let dist = direct || s.usesVehicleTripDistance ? trip.value : "--"
    let duration = direct || s.usesVehicleRunningTime ? nightDuration(s.displayedTripDurationSec) : "--"
    let maxText = direct ? top.value : "--"
    let avgText = direct ? avg.value : "--"
    let tires = hasPriorityTirePressure(ctx)
    canvas.save()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    sceneArt(canvas,id,1.0)
    if shift < 1.0 && old != id {
        sceneArt(canvas,old,0.45*(1.0-shift)*(1.0-shift))
    }
    if id == "0" {
        canvas.translate(dx:0.0,dy:-13.72)
        canvas.scale(sx:1.0,sy:1.09463)
    }
    unleashed(canvas,id,t,air,orbit,part,capacity,pct,intensity,intro,regen || signed < -0.010,col,tint)
    let blink = blinkValue(t)
    if blink < 0.17 {
        let lid = blink < 0.079 ? "2" : "1"
        let xx = id == "0" ? 470.0 : (id == "2" ? 190.0 : (id == "3" ? 210.0 : 516.0))
        let yy = id == "0" ? 145.0 : (id == "2" ? 220.0 : (id == "3" ? 215.0 : 147.0))
        canvas.drawImage(name:"lid"+id+"f"+lid,cx:xx,cy:yy,width:id == "0" ? 140.0*300.0/340.0 : 140.0,height:90.0)
    }
    canvas.restore()
    canvas.save()
    canvas.clipOutKeepouts()
    canvas.scale(sx:ctx.screen.width/848.0,sy:ctx.screen.height/480.0)
    if id == "0" {
        racing(canvas,direct,v,164.0,263.0,110.0,0.0,false)
        tag(canvas,"KM/H",165.0,331.0,16.0,white)
        tag(canvas,watts,175.0,362.0,ws,tint)
        tag(canvas,gText,164.0,385.0,18.0,flow)
        tag(canvas,soc,kafkaX(740.0),335.0,strLen(soc)>3 ? 36.0 : 43.0,bat)
        tag(canvas,rangeText,kafkaX(740.0),369.0,19.0,gold)
        tag(canvas,volt,kafkaX(740.0),391.0,16.0,white)
        crimsonGlow(canvas,kafkaX(737.0),281.0,22.0,col,0.23+0.64*capacity)
        edgeStrip(canvas,43.0,372.0,60.0,0.0,9,part,tint,6.0)
        if !nav { tag(canvas,gs,kafkaX(199.0),77.0,strLen(gs)>1 ? 20.0 : 27.0,col) }
    } else if id == "2" {
        racing(canvas,direct,v,458.0,208.0,103.0,0.0,false)
        tag(canvas,"KM/H",459.0,279.0,16.0,white)
        tag(canvas,watts,460.0,302.0,ws,tint)
        tag(canvas,gText,460.0,324.0,16.0,flow)
        tag(canvas,soc,95.0,373.0,strLen(soc)>3 ? 31.0 : 37.0,bat)
        tag(canvas,rangeText,95.0,406.0,18.0,gold)
        tag(canvas,volt,95.0,428.0,15.0,white)
        if level > 0 { canvas.drawArc(cx:94.0,cy:395.0,radius:58.0,startDeg:138.0,endDeg:138.0+264.0*capacity,color:col,lineWidth:2.2) }
        if !nav { tag(canvas,gs,52.0,91.0,strLen(gs)>1 ? 22.0 : 32.0,col) }
        for i in 0..<20 {
            let j = toDouble(i)
            let a = 3.62-j*0.161
            let x = 453.0+142.0*dCos(a)
            let y = 216.0+137.0*dSin(a)
            let hot = part*20.0-j
            let p = DashPath()
            p.moveTo(453.0+152.0*dCos(a+0.068),216.0+147.0*dSin(a+0.068))
            p.lineTo(453.0+152.0*dCos(a-0.068),216.0+147.0*dSin(a-0.068))
            p.lineTo(453.0+132.0*dCos(a-0.068),216.0+127.0*dSin(a-0.068))
            p.lineTo(453.0+132.0*dCos(a+0.068),216.0+127.0*dSin(a+0.068))
            p.close()
            canvas.fillPath(path:p,color:withAlpha(tint,0.08+0.44*dClamp(hot,0.0,1.0)))
            canvas.strokePath(path:p,color:withAlpha(hot > 0.0 ? white : gold,0.43),lineWidth:0.8)
            railStar(canvas,x,y,4.3,withAlpha(gold,hot > 0.0 ? 0.82 : 0.25))
            if hot > 0.0 { crimsonGlow(canvas,x,y,13.0,tint,0.4+0.34*dSin(air-j*0.9)) }
        }
    } else if id == "3" {
        racing(canvas,direct,v,469.0,215.0,111.0,0.0,true)
        tag(canvas,"KM/H",467.0,288.0,18.0,white)
        let mode = !direct ? "NO BLE" : (parked ? "STANDBY" : (regen ? "REGEN" : (w >= 4000.0 ? "OVERDRIVE" : (w >= 1500.0 ? "IGNITION" : "CRUISE"))))
        tag(canvas,mode,481.0,139.0,14.0,tint)
        edgeStrip(canvas,303.0,342.0,204.0,0.0,16,part,tint,13.0)
        tag(canvas,watts,573.0,335.0,ws,regen ? tint : white)
        edgeStrip(canvas,380.0,398.0,73.0,-0.2,8,intensity,flow,8.0)
        tag(canvas,gText,510.0,391.0,19.0,flow)
        tag(canvas,soc,728.0,332.0,strLen(soc)>3 ? 32.0 : 39.0,bat)
        tag(canvas,rangeText,692.0,378.0,16.0,white)
        tag(canvas,volt,772.0,378.0,16.0,white)
        for i in 0..<6 {
            let j = toDouble(i)
            canvas.drawLine(x1:783.0+j*2.9,y1:364.0-j*9.0,x2:796.0+j*2.9,y2:364.0-j*9.0,color:withAlpha(col,0.19+0.81*dClamp(capacity*6.0-j,0.0,1.0)),width:5.0)
        }
        if !nav { tag(canvas,gs,36.0,70.0,strLen(gs)>1 ? 18.0 : 30.0,white) }
    } else {
        racing(canvas,direct,v,172.0,272.0,117.0,-10.0,false)
        tag(canvas,"KM/H",317.0,298.0,14.0,white)
        tag(canvas,watts,485.0,341.0,ws+2.0,tint)
        tag(canvas,gText,479.0,370.0,19.0,flow)
        tag(canvas,soc,709.0,325.0,strLen(soc)>3 ? 39.0 : 46.0,bat)
        tag(canvas,rangeText,709.0,364.0,20.0,gold)
        tag(canvas,volt,709.0,387.0,16.0,white)
        if level > 0 { canvas.drawArc(cx:710.0,cy:350.0,radius:86.0,startDeg:145.0,endDeg:145.0+255.0*capacity,color:col,lineWidth:2.5) }
        if !nav { tag(canvas,gs,124.0,105.0,34.0,col) }
        for j in 0..<25 {
            let u = toDouble(j)/24.0
            let x = 364.0+238.0*u
            let y = 340.0-69.0*u-13.0*u*u
            canvas.drawLine(x1:x,y1:y,x2:x+4.0,y2:y-9.0,color:withAlpha(tint,0.19+0.81*dClamp(part*25.0-toDouble(j),0.0,1.0)),width:2.8)
        }
    }
    let left = id == "0" ? 20.0 : (id == "2" ? 568.0 : (id == "3" ? 199.0 : 18.0))
    let row = id == "0" ? 410.0 : (id == "2" ? 342.0 : (id == "3" ? 435.0 : 448.0))
    let step = id == "3" ? 116.0 : (id == "4" ? 149.0 : 131.0)
    let second = id == "4" ? row : row+(id == "0" ? 27.0 : 24.0)
    let next = id == "4" ? left+step*2.0 : left
    nightStat(canvas,left,row,"TRIP",dist,id == "3" ? "" : "km")
    nightStat(canvas,left+step,row,"TIME",duration,"")
    nightStat(canvas,next,second,"MAX",maxText,"")
    nightStat(canvas,next+step,second,"AVG",avgText,"")
    let tireX = id == "0" ? 14.0 : (id == "2" ? 566.0 : (id == "3" ? 434.0 : 351.0))
    let tireY = id == "0" ? 454.0 : (id == "2" ? 381.0 : (id == "3" ? 440.0 : 397.0))
    if tires { drawTirePressureWidget(canvas:canvas,rect:DashRect(x:tireX,y:tireY,width:id == "3" ? 200.0 : 232.0,height:22.0),ctx:ctx,pal:pal,showFrame:false) }
    let ax = id == "0" ? 517.0 : (id == "2" ? 738.0 : (id == "3" ? 751.0 : 204.0))
    let ay = id == "0" ? 454.0 : (id == "2" ? 309.0 : (id == "3" ? 277.0 : 407.0))
    if smart { tag(canvas,"BMS",ax-77.0,ay,13.5,col) }
    if temp != nil { tag(canvas,"AIR "+fmt0(temp ?? 0.0)+"°C",ax,ay,15.0,white) }
    if !direct && id != "3" { tag(canvas,"NO BLE",555.0,72.0,15.0,pal.accentWarn) }
    if nav {
        if id == "4" { canvas.fillRect(rect:DashRect(x:257.0,y:84.0,width:37.0,height:28.0),color:rgba(4.0,4.0,6.0)) }
        canvas.save()
        canvas.translate(dx:0.0,dy:12.0)
        canvas.scale(sx:id == "4" ? 1.14 : 1.0,sy:0.76)
        routeEN(canvas,ctx,col)
        canvas.restore()
        tag(canvas,gs,228.0,71.0,25.0,col)
    }
    canvas.restore()
}
