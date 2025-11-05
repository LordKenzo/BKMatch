//
//  BasketballCourtView.swift
//  BKMatch
//
//  Vector-based basketball court drawing
//

import SwiftUI

struct BasketballCourtView: View {
    let width: CGFloat
    let height: CGFloat
    var onCourtTapped: ((CGPoint) -> Void)?

    // Court dimensions (relative to size)
    private var courtInset: CGFloat { width * 0.05 }
    private var courtWidth: CGFloat { width - (courtInset * 2) }
    private var courtHeight: CGFloat { height - (courtInset * 2) }

    // Three-point line parameters (NBA proportions adapted)
    private var threePointRadius: CGFloat { courtWidth * 0.35 }
    private var threePointStraightDistance: CGFloat { courtWidth * 0.15 }

    // Paint area
    private var paintWidth: CGFloat { courtWidth * 0.35 }
    private var paintHeight: CGFloat { courtHeight * 0.19 }

    // Basket
    private var basketRadius: CGFloat { courtWidth * 0.045 }
    private var basketFromBaseline: CGFloat { courtHeight * 0.05 }

    var body: some View {
        ZStack {
            // Court background
            Rectangle()
                .fill(Color(red: 0.85, green: 0.65, blue: 0.4))
                .overlay(
                    Rectangle()
                        .stroke(Color.white, lineWidth: 3)
                )

            // Center circle
            Circle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: courtWidth * 0.25, height: courtWidth * 0.25)
                .position(x: width / 2, y: height / 2)

            // Half court line
            Rectangle()
                .fill(Color.white)
                .frame(width: courtWidth, height: 2)
                .position(x: width / 2, y: height / 2)

            // Top half court elements
            topHalfCourtElements()
                .offset(y: -height / 2)

            // Bottom half court elements
            bottomHalfCourtElements()
                .offset(y: height / 2)
        }
        .frame(width: width, height: height)
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onEnded { value in
                    onCourtTapped?(value.location)
                }
        )
    }

    // Top half (opponent's basket)
    private func topHalfCourtElements() -> some View {
        ZStack {
            // Three-point line (arc)
            ThreePointArc(
                radius: threePointRadius,
                straightDistance: threePointStraightDistance,
                isTop: true
            )
            .stroke(Color.white, lineWidth: 2)
            .frame(width: courtWidth, height: courtHeight / 2)

            // Paint area
            Rectangle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: paintWidth, height: paintHeight)
                .position(x: width / 2, y: paintHeight / 2 + courtInset)

            // Free throw circle
            Circle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: paintWidth * 0.9, height: paintWidth * 0.9)
                .position(x: width / 2, y: paintHeight + courtInset)

            // Basket
            Circle()
                .stroke(Color.orange, lineWidth: 3)
                .frame(width: basketRadius * 2, height: basketRadius * 2)
                .position(x: width / 2, y: basketFromBaseline + courtInset)

            // Backboard
            Rectangle()
                .fill(Color.white)
                .frame(width: courtWidth * 0.25, height: 4)
                .position(x: width / 2, y: courtInset)
        }
    }

    // Bottom half (my team's basket)
    private func bottomHalfCourtElements() -> some View {
        ZStack {
            // Three-point line (arc)
            ThreePointArc(
                radius: threePointRadius,
                straightDistance: threePointStraightDistance,
                isTop: false
            )
            .stroke(Color.white, lineWidth: 2)
            .frame(width: courtWidth, height: courtHeight / 2)

            // Paint area
            Rectangle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: paintWidth, height: paintHeight)
                .position(x: width / 2, y: courtHeight / 2 - paintHeight / 2 - courtInset)

            // Free throw circle
            Circle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: paintWidth * 0.9, height: paintWidth * 0.9)
                .position(x: width / 2, y: courtHeight / 2 - paintHeight - courtInset)

            // Basket
            Circle()
                .stroke(Color.orange, lineWidth: 3)
                .frame(width: basketRadius * 2, height: basketRadius * 2)
                .position(x: width / 2, y: courtHeight - basketFromBaseline - courtInset)

            // Backboard
            Rectangle()
                .fill(Color.white)
                .frame(width: courtWidth * 0.25, height: 4)
                .position(x: width / 2, y: courtHeight - courtInset)
        }
    }

    // Helper function to check if point is in three-point zone
    func isThreePointShot(point: CGPoint) -> Bool {
        let center = CGPoint(x: width / 2, y: height / 2)

        // Determine which half
        let isTopHalf = point.y < center.y

        // Get basket position
        let basketY = isTopHalf ? courtInset + basketFromBaseline : height - courtInset - basketFromBaseline
        let basketPoint = CGPoint(x: center.x, y: basketY)

        // Distance from basket
        let distance = sqrt(pow(point.x - basketPoint.x, 2) + pow(point.y - basketPoint.y, 2))

        return distance > threePointRadius
    }
}

// Custom shape for three-point arc
struct ThreePointArc: Shape {
    let radius: CGFloat
    let straightDistance: CGFloat
    let isTop: Bool

    func path(in rect: CGRect) -> Path {
        var path = Path()

        let center = CGPoint(x: rect.midX, y: isTop ? rect.minY : rect.maxY)
        let startAngle: Angle = isTop ? .degrees(35) : .degrees(-145)
        let endAngle: Angle = isTop ? .degrees(145) : .degrees(-35)

        // Draw the arc
        path.addArc(
            center: center,
            radius: radius,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: !isTop
        )

        return path
    }
}

struct BasketballCourtView_Previews: PreviewProvider {
    static var previews: some View {
        BasketballCourtView(width: 300, height: 500)
            .previewLayout(.sizeThatFits)
    }
}
