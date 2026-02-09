//
//  NozzleModelParameters.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/15/23.
//

import Foundation

/*
 NozzleData structure sets parameters needed for calculation of spray droplet size.
 
 highSpeedDataArray contains all high speed nozzles for which models exists, as well as their specific parameters
 */

struct NozzleModelParameters: Identifiable, Hashable, Codable {
    var id: String { name }
    let name: String
    let orificeSizes: [Double]
    let angles: [Double]
    let angleLabel: String
    let adjustmentFactors: [Double]
    let speedRange: [Double]
    let pressureRange: [Double]
    let dv10Coefficients: [Double]
    let dv50Coefficients: [Double]
    let dv90Coefficients: [Double]
    let v100Coefficients: [Double]
    let v200Coefficients: [Double]
    let flowRateCoefficientA: [Double]
    let flowRateCoefficientB: [Double]
}

