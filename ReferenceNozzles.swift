//
//  ReferenceNozzles.swift
//  NewNozzleModels
//
//  Created by Bradley Fritz on 3/22/23.
//

import Foundation

struct ReferenceData: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let dv10: [Double]
    let dv50: [Double]
    let dv90: [Double]
    let rank: Int
    // let color: 
}

let referenceNozzles: [ReferenceData] = [
    ReferenceData(name: "Very Fine",
                  dv10: [0.0, 59.5],
                  dv50: [0.0, 134.4],
                  dv90: [134.4, 236.4],
                  rank: 0
                 ),
    ReferenceData(name: "Fine",
                  dv10: [59.5, 110.3],
                  dv50: [134.4, 248.1],
                  dv90: [236.4, 409.4],
                  rank: 1
                  ),
    ReferenceData(name: "Medium",
                  dv10: [110.3, 162.0],
                  dv50: [248.1, 357.8],
                  dv90: [409.4, 584.0],
                  rank: 2
                  ),
    ReferenceData(name:"Coarse",
                  dv10: [162.0, 201.0],
                  dv50: [357.8, 443.0],
                  dv90: [584.0, 750.0],
                  rank: 3
                  ),
    ReferenceData(name: "Very Coarse",
                  dv10: [201.0, 285.0],
                  dv50: [443.0, 599.0],
                  dv90: [750.0, 951.0],
                  rank: 4
                 ),
    ReferenceData(name:"Extra Coarse",
                  dv10: [285.0, 361.0],
                  dv50: [599.0, 754.0],
                  dv90: [951.0, 1182.0],
                  rank: 5
                  ),
    ReferenceData(name:"Ultra Coarse",
                  dv10: [361.0, 65535],
                  dv50: [754.0, 65535],
                  dv90: [1182.0, 65535],
                  rank: 6
                  ),
]
