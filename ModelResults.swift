//
//  ModelResults.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//
/*
 ModelResults structure model contains results for selected nozzle model calculations
 */

import Foundation

struct NozzleItem {
    var name: String
    var orifice: Double
    var angle: Int
    var adjustmentFactors: [Double]
    var dv10Coefficients: [Double]
    var dv50Coefficients: [Double]
    var dv90Coefficients: [Double]
    var dv10: Double
    var dv50: Double
    var dv90: Double
    var v100Coefficients: [Double]
    var v200Coefficients: [Double]
    var v100: Double
    var v200: Double
    var flowrateCoefficientA: Double
    var flowrateCoefficientB: Double
    var nozzleFlowrate: Double
    var numberNozzlesNeeded: Int
    var selectedOrificeIndex: Int
    var selectedAngleIndex: Int
    var selectedNozzleIndex: Int
    
    init(name: String, orifice: Double, angle: Int, adjustmentFactors: [Double], dv10Coefficients: [Double], dv50Coefficients: [Double], dv90Coefficients: [Double], dv10: Double, dv50: Double, dv90: Double, v100Coefficients: [Double], v200Coefficients: [Double], v100: Double, v200: Double, flowrateCoefficientA: Double, flowrateCoefficientB: Double, nozzleFlowrate: Double, numberNozzlesNeeded: Int, selectedOrificeIndex: Int, selectedAngleIndex: Int, selectedNozzleIndex: Int) {
        self.name = name
        self.name = name
        self.orifice = orifice
        self.angle = angle
        self.adjustmentFactors = adjustmentFactors
        self.dv10Coefficients = dv10Coefficients
        self.dv50Coefficients = dv50Coefficients
        self.dv90Coefficients = dv90Coefficients
        self.dv10 = dv10
        self.dv50 = dv50
        self.dv90 = dv90
        self.v100Coefficients = v100Coefficients
        self.v200Coefficients = v200Coefficients
        self.v100 = v100
        self.v200 = v200
        self.flowrateCoefficientA = flowrateCoefficientA
        self.flowrateCoefficientB = flowrateCoefficientB
        self.nozzleFlowrate = nozzleFlowrate
        self.numberNozzlesNeeded = numberNozzlesNeeded
        self.selectedOrificeIndex = selectedOrificeIndex
        self.selectedAngleIndex = selectedAngleIndex
        self.selectedNozzleIndex = selectedNozzleIndex
    }
}

struct ModelResults: Identifiable {
    let id: UUID
    var setup: String
    var model: String // High or Low speed
    var nozzleItem: NozzleItem
    var nozzleItem2: NozzleItem
    var isSecondNozzle: Bool
    var pressure: Double
    var speed: Double // Airspeed
    var sizeClass: String
    var swathWidth: Double
    var sprayRate: Double
    var theme: Theme
    var dv10: Double
    var dv50: Double
    var dv90: Double
    var v100: Double
    var v200: Double
    var systemFlowrate: Double
    
    init(id: UUID = UUID(), setup: String, model: String, nozzleItem: NozzleItem, nozzleItem2: NozzleItem, isSecondNozzle: Bool, pressure: Double, speed: Double, sizeClass: String, swathWidth: Double, sprayRate: Double, theme: Theme, dv10: Double, dv50: Double, dv90: Double, v100: Double, v200: Double, systemFlowrate:  Double) {
        self.id = id
        self.setup = setup
        self.model = model
        self.nozzleItem = nozzleItem
        self.nozzleItem2 = nozzleItem2
        self.isSecondNozzle = isSecondNozzle
        self.pressure = pressure
        self.speed = speed
        self.sizeClass = sizeClass
        self.swathWidth = swathWidth
        self.sprayRate = sprayRate
        self.theme = theme
        self.dv10 = dv10
        self.dv50 = dv50
        self.dv90 = dv90
        self.v100 = v100
        self.v200 = v200
        self.systemFlowrate = systemFlowrate
    }
}

extension ModelResults {
    
    // Data nested type defined with default values
    struct Data {
        var setup: String = ""
        var model: String = ""
        var nozzleItem: NozzleItem = NozzleItem(name: "", orifice: 0.0, angle: 0, adjustmentFactors: [], dv10Coefficients: [], dv50Coefficients: [], dv90Coefficients: [], dv10: 0.0, dv50: 0.0, dv90: 0.0, v100Coefficients: [], v200Coefficients: [], v100: 0.0, v200: 0.0, flowrateCoefficientA: 0.0, flowrateCoefficientB: 0.0, nozzleFlowrate: 0.0, numberNozzlesNeeded: 0, selectedOrificeIndex: 0, selectedAngleIndex: 0, selectedNozzleIndex: 0)
        var nozzleItem2: NozzleItem = NozzleItem(name: "", orifice: 0.0, angle: 0, adjustmentFactors: [], dv10Coefficients: [], dv50Coefficients: [], dv90Coefficients: [], dv10: 0.0, dv50: 0.0, dv90: 0.0, v100Coefficients: [], v200Coefficients: [], v100: 0.0, v200: 0.0, flowrateCoefficientA: 0.0, flowrateCoefficientB: 0.0, nozzleFlowrate: 0.0, numberNozzlesNeeded: 0, selectedOrificeIndex: 0, selectedAngleIndex: 0, selectedNozzleIndex: 0)
        var isSecondNozzle: Bool = false
        var pressure: Double = 0
        var speed: Double = 0
        var sizeClass: String = ""
        var swathWidth: Double = 0.0
        var sprayRate: Double = 0.0
        var theme: Theme = .periwinkle
        var dv10: Double = 0.0
        var dv50: Double = 0.0
        var dv90: Double = 0.0
        var v100: Double = 0.0
        var v200: Double = 0.0
        var systemFlowrate: Double = 0.0
    }
    
    // Computed data property that returns Data with the ModelResults property values
    var data: Data {
        Data(setup: setup, model: model, nozzleItem: nozzleItem, nozzleItem2: nozzleItem2, isSecondNozzle: isSecondNozzle, pressure: pressure, speed: speed, sizeClass: sizeClass, swathWidth: swathWidth, sprayRate: sprayRate, theme: theme, dv10: dv10, dv50: dv50, dv90: dv90, v100: v100, v200: v200, systemFlowrate: systemFlowrate)
    }
    
    mutating func update(from data: Data) {
        self.setup = data.setup
        self.model = data.model
        self.nozzleItem = data.nozzleItem
        self.nozzleItem2 = data.nozzleItem2
        self.isSecondNozzle = data.isSecondNozzle
        self.pressure = data.pressure
        self.speed = data.speed
        self.sizeClass = data.sizeClass
        self.swathWidth = data.swathWidth
        self.sprayRate = data.sprayRate
        self.theme = data.theme
        self.dv10 = data.dv10
        self.dv50 = data.dv50
        self.dv90 = data.dv90
        self.v100 = data.v100
        self.v200 = data.v200
        self.systemFlowrate = data.systemFlowrate
    }
    
    mutating func calcDSD(from data: Data) {
        // Nozzle 1 DSD
        self.nozzleItem = calculateDSD(for: self.nozzleItem, with: data)
        // Nozzle 2 DSD
        if self.isSecondNozzle == true {
            self.nozzleItem2 = calculateDSD(for: self.nozzleItem2, with: data)
        }
        
        if self.isSecondNozzle == false {
            self.dv10 = self.nozzleItem.dv10
            self.dv50 = self.nozzleItem.dv50
            self.dv90 = self.nozzleItem.dv90
            self.v100 = self.nozzleItem.v100
            self.v200 = self.nozzleItem.v200
            self.sizeClass = determineClass(dv10: self.dv10, dv50: self.dv50)
            self.systemFlowrate = self.nozzleItem.nozzleFlowrate * Double(self.nozzleItem.numberNozzlesNeeded)
        }
        
        if self.isSecondNozzle == true {
            self.dv10 = ((self.nozzleItem.nozzleFlowrate * self.nozzleItem.dv10) + (self.nozzleItem2.nozzleFlowrate * self.nozzleItem2.dv10)) / (self.nozzleItem.nozzleFlowrate + self.nozzleItem2.nozzleFlowrate)
            self.dv50 = ((self.nozzleItem.nozzleFlowrate * self.nozzleItem.dv50) + (self.nozzleItem2.nozzleFlowrate * self.nozzleItem2.dv50)) / (self.nozzleItem.nozzleFlowrate + self.nozzleItem2.nozzleFlowrate)
            self.dv90 = ((self.nozzleItem.nozzleFlowrate * self.nozzleItem.dv90) + (self.nozzleItem2.nozzleFlowrate * self.nozzleItem2.dv90)) / (self.nozzleItem.nozzleFlowrate + self.nozzleItem2.nozzleFlowrate)
            self.v100 = ((self.nozzleItem.nozzleFlowrate * self.nozzleItem.v100) + (self.nozzleItem2.nozzleFlowrate * self.nozzleItem2.v100)) / (self.nozzleItem.nozzleFlowrate + self.nozzleItem2.nozzleFlowrate)
            self.v200 = ((self.nozzleItem.nozzleFlowrate * self.nozzleItem.v200) + (self.nozzleItem2.nozzleFlowrate * self.nozzleItem2.v200)) / (self.nozzleItem.nozzleFlowrate + self.nozzleItem2.nozzleFlowrate)
            self.sizeClass = determineClass(dv10: self.dv10, dv50: self.dv50)
            self.systemFlowrate = self.nozzleItem.nozzleFlowrate * Double(self.nozzleItem.numberNozzlesNeeded) + self.nozzleItem2.nozzleFlowrate * Double(self.nozzleItem2.numberNozzlesNeeded)
        }
    }
    
    func calculateDSD(for nozzleItem: NozzleItem, with data: Data) -> NozzleItem {
        var updatedNozzleItem = nozzleItem
            updatedNozzleItem.dv10 = calculateDropletSize(orifice: nozzleItem.orifice, speed: data.speed, pressure: data.pressure, angle: nozzleItem.angle, adjustFactors: nozzleItem.adjustmentFactors, coefficients: nozzleItem.dv10Coefficients)
            updatedNozzleItem.dv50 = calculateDropletSize(orifice: nozzleItem.orifice, speed: data.speed, pressure: data.pressure, angle: nozzleItem.angle, adjustFactors: nozzleItem.adjustmentFactors, coefficients: nozzleItem.dv50Coefficients)
            updatedNozzleItem.dv90 = calculateDropletSize(orifice: nozzleItem.orifice, speed: data.speed, pressure: data.pressure, angle: nozzleItem.angle, adjustFactors: nozzleItem.adjustmentFactors, coefficients: nozzleItem.dv90Coefficients)
            updatedNozzleItem.v100 = calculateDropletSize(orifice: nozzleItem.orifice, speed: data.speed, pressure: data.pressure, angle: nozzleItem.angle, adjustFactors: nozzleItem.adjustmentFactors, coefficients: nozzleItem.v100Coefficients)
            updatedNozzleItem.v200 = calculateDropletSize(orifice: nozzleItem.orifice, speed: data.speed, pressure: data.pressure, angle: nozzleItem.angle, adjustFactors: nozzleItem.adjustmentFactors, coefficients: nozzleItem.v200Coefficients)
        
        // Check and fix values less than 0.0
            if updatedNozzleItem.v100 < 0.0 { updatedNozzleItem.v100 = 0.01 }
            if updatedNozzleItem.v200 < 0.0 { updatedNozzleItem.v200 = 0.02 }
            
            updatedNozzleItem.nozzleFlowrate = calculateNozzleFlowrate(coefficientA: nozzleItem.flowrateCoefficientA, coefficientB: nozzleItem.flowrateCoefficientB, pressure: data.pressure)
            updatedNozzleItem.numberNozzlesNeeded = calculateNumberOfNozzlesNeeded(sprayRate: data.sprayRate, speed: data.speed, swathWidth: data.swathWidth, nozzleFlowrate: updatedNozzleItem.nozzleFlowrate)
            
        return updatedNozzleItem
    }
    
    init(data: Data) {
        id = UUID()
        setup = data.setup
        model = data.model
        nozzleItem = data.nozzleItem
        nozzleItem2 = data.nozzleItem2
        isSecondNozzle = data.isSecondNozzle
        pressure = data.pressure
        speed = data.speed
        sizeClass = data.sizeClass
        swathWidth = data.swathWidth
        sprayRate = data.sprayRate
        theme = data.theme
        dv10 = data.dv10
        dv50 = data.dv50
        dv90 = data.dv90
        v100 = data.v100
        v200 = data.v200
        systemFlowrate = data.systemFlowrate
    }
        
    func calculateDropletSize(orifice: Double, speed: Double, pressure: Double, angle: Int, adjustFactors: [Double], coefficients: [Double]) -> Double {
        let oA = (orifice - adjustFactors[0]) / adjustFactors[1]
        let aA = (speed - adjustFactors[2]) / adjustFactors[3]
        let pA = (pressure - adjustFactors[4]) / adjustFactors[5]
        let anA = (Double(angle) - adjustFactors[6]) / adjustFactors[7]
        return (coefficients[0] +
                oA * coefficients[1] + aA * coefficients[2] + pA * coefficients[3] + anA * coefficients[4] +
                oA * aA * coefficients[5] + oA * pA * coefficients[6] + aA * pA * coefficients[7] +
                oA * anA * coefficients[8] + aA * anA * coefficients[9] + pA * anA * coefficients[10] +
                (oA * oA) * coefficients[11] + (aA * aA) * coefficients[12] + (pA * pA) * coefficients[13] +
                (anA * anA) * coefficients[14])
    }
    
    func calculateNozzleFlowrate(coefficientA: Double, coefficientB: Double, pressure: Double) -> Double {
        return coefficientA * pow(pressure, coefficientB)
    }
    
    func calculateNumberOfNozzlesNeeded(sprayRate: Double, speed: Double, swathWidth: Double, nozzleFlowrate: Double) -> Int {
        if nozzleFlowrate != 0 {
            return Int(sprayRate * speed * swathWidth / (495.0 * nozzleFlowrate))
        } else {
            return 0
        }
    }
    
    func determineClass(dv10: Double, dv50: Double) -> String {
        var sprayClass = "Ultra Coarse"
        var dvRank = Int.max

        // Determine the Rank for dv10 value
        for referenceNozzle in referenceNozzles {
            if (dv10 >= referenceNozzle.dv10[0] && dv10 <= referenceNozzle.dv10[1]) {
                    dvRank = min(dvRank, referenceNozzle.rank)
            }
        }
        // Determine the Rank for dv50 value
        for referenceNozzle in referenceNozzles {
            if (dv50 >= referenceNozzle.dv50[0] && dv50 <= referenceNozzle.dv50[1]) {
                    dvRank = min(dvRank, referenceNozzle.rank)
            }
        }
               
        if dvRank == 0 {
            sprayClass = "Very Fine"
        } else if dvRank == 1 {
            sprayClass = "Fine"
        } else if dvRank == 2 {
            sprayClass = "Medium"
        } else if dvRank == 3 {
            sprayClass = "Coarse"
        } else if dvRank == 4 {
            sprayClass = "Very Coarse"
        } else if dvRank == 5 {
            sprayClass = "Extra Coarse"
        } else if dvRank == 6 {
            sprayClass = "Ultra Coarse"
        }
        
        return sprayClass
    }
}

extension ModelResults {
    static let sampleData: [ModelResults] =
    [
        ModelResults(setup: "Sample", model: "High", nozzleItem: NozzleItem(name: "Steel Disc Core 45", orifice: 2, angle: 0, adjustmentFactors: [9,7,150,30,60,30,45,45], dv10Coefficients: [71.07988426,6.408277778,-17.77781759,-0.984157145,-8.495773095,-4.146508201,0.832433165,1.164041668,0.377128301,-1.0905,-1.537041666,-2.476474653,3.669033896,-0.672299434,-3.471799434], dv50Coefficients: [179.4538835,23.30157409,-35.55823255,-2.027162809,-18.69019354,-11.82131797,-0.553923165,3.429145844,3.722307403,-0.289395835,-2.197395831,-14.56585429,4.392037642,-0.897962309,-8.319129009], dv90Coefficients: [350.5048619,54.76342592,-63.14502177,-0.390516869,-21.39412019,-23.70920523,-0.515563076,5.048854156,18.21226122,2.343395844,-2.641729169,-34.52208127,8.246797561,3.830630861,-44.75820244], dv10: 55.0, dv50: 125.2, dv90: 555.2, v100Coefficients: [18.2467119,-5.525358221,10.46253982,0.594427529,6.583765366,-1.002647218,-0.391000712,-0.634345729,-3.276052796,3.925032646,1.377036479,3.15927614,1.516661888,0.187894558,3.043960723], v200Coefficients: [57.47569444,-10.61666667,14.42302036,0.433144796,7.20418552,4.600282805,0.338122172,-1.91875,-2.886312217,-1.06875,1.14375,7.682780132,-0.690677966,0.409322034,4.609322034], v100: 11.0, v200: 66.3, flowrateCoefficientA: 0.034075, flowrateCoefficientB: 0.48441, nozzleFlowrate: 2.0, numberNozzlesNeeded: 50, selectedOrificeIndex: 0, selectedAngleIndex: 0, selectedNozzleIndex: 0), nozzleItem2: NozzleItem(name: "Steel Disc Core 45", orifice: 2, angle: 0, adjustmentFactors: [9,7,150,30,60,30,45,45], dv10Coefficients: [71.07988426,6.408277778,-17.77781759,-0.984157145,-8.495773095,-4.146508201,0.832433165,1.164041668,0.377128301,-1.0905,-1.537041666,-2.476474653,3.669033896,-0.672299434,-3.471799434], dv50Coefficients: [179.4538835,23.30157409,-35.55823255,-2.027162809,-18.69019354,-11.82131797,-0.553923165,3.429145844,3.722307403,-0.289395835,-2.197395831,-14.56585429,4.392037642,-0.897962309,-8.319129009], dv90Coefficients: [350.5048619,54.76342592,-63.14502177,-0.390516869,-21.39412019,-23.70920523,-0.515563076,5.048854156,18.21226122,2.343395844,-2.641729169,-34.52208127,8.246797561,3.830630861,-44.75820244], dv10: 55.0, dv50: 125.2, dv90: 555.2, v100Coefficients: [18.2467119,-5.525358221,10.46253982,0.594427529,6.583765366,-1.002647218,-0.391000712,-0.634345729,-3.276052796,3.925032646,1.377036479,3.15927614,1.516661888,0.187894558,3.043960723], v200Coefficients: [57.47569444,-10.61666667,14.42302036,0.433144796,7.20418552,4.600282805,0.338122172,-1.91875,-2.886312217,-1.06875,1.14375,7.682780132,-0.690677966,0.409322034,4.609322034], v100: 11.0, v200: 66.3, flowrateCoefficientA: 0.034075, flowrateCoefficientB: 0.48441, nozzleFlowrate: 2.0, numberNozzlesNeeded: 50, selectedOrificeIndex: 0, selectedAngleIndex: 0, selectedNozzleIndex: 0), isSecondNozzle: true, pressure: 40.0, speed: 140.0, sizeClass: "Medium", swathWidth: 65, sprayRate: 5, theme: .periwinkle, dv10: 72.0, dv50: 163.0, dv90: 273.0, v100: 18.14, v200: 55.2, systemFlowrate: 20)
    ]
                     }
