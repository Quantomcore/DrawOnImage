
import UIKit
import PlaygroundSupport

let image = UIImage(resource: ImageResource(name: "ballerina.jpg", bundle: Bundle.main))
var imageView = UIImageView(image: image)
let imageSize = image.size
// Rectangle Dimensions
let rectanglehHeight: CGFloat = 300
let rectangleWidth: CGFloat = 200
let rectangleX = imageSize.width/2 - rectangleWidth/2
let rectangleY = imageSize.height/2 - rectanglehHeight/2

// Initiate drawing area
UIGraphicsBeginImageContextWithOptions(imageSize, true, 0.0)
// Get current core graphics context(canvas)
let context = UIGraphicsGetCurrentContext()
// To fill the whole canvas on the image
image.draw(in: CGRect(origin: .zero, size: imageSize))
// Save the current settings
context?.saveGState()
// line joint rounded instead of sharp angles
context?.setLineJoin(.round)
// Stroke(outline) color
context?.setStrokeColor(UIColor.red.cgColor)
// fill color
context?.setFillColor(CGColor(red: 1, green: 0, blue: 0, alpha: 0.3))
// add rectangle with dimensions
let rectangle = CGRect(x: rectangleX, y: rectangleY, width: rectangleWidth, height: rectanglehHeight)
context?.addRect(rectangle)
// Draw Path set stroke with Fill mode
context?.drawPath(using: CGPathDrawingMode.fillStroke)
// Restore the previously saved drawing states
context?.restoreGState()
// New image with captured that has been drwan in current image context
let drawnImage = UIGraphicsGetImageFromCurrentImageContext()
// Closes and cleans up currrent image context
UIGraphicsEndImageContext()
// Replace with orignal image
imageView.image = drawnImage

// Preview on Playground
#if os(iOS)
PlaygroundPage.current.liveView = imageView
#endif

