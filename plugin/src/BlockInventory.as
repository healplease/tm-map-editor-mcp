// BlockInventory.as — Returns a curated list of known valid block names.
//
// This is a static list of commonly used Trackmania 2020 Stadium blocks.
// Block names are case-sensitive internal IDs.
//
// To discover additional blocks:
//   - Open the in-game block selector and hover over a block to see its ID
//     in the Openplanet log (when Editor++ is loaded)
//   - Browse: GameData\Stadium\GameCtnBlockInfo\ in the game files
//
// Categories: Tech Roads, Dirt Roads, Special/Gameplay, Platform

namespace BlockInventory {

    string GetAvailableBlocks(const string&in id) {
        Json::Value@ arr = Json::Array();

        // ----------------------------------------------------------------
        // Tech (Stadium surface) Roads
        // ----------------------------------------------------------------
        arr.Add("RoadTechStraight");
        arr.Add("RoadTechStraightX2");
        arr.Add("RoadTechStraightX4");
        arr.Add("RoadTechCurve2");          // 90° curve
        arr.Add("RoadTechCurve3");          // S-curve / chicane
        arr.Add("RoadTechSlope2Start");     // Ramp start (bottom)
        arr.Add("RoadTechSlope2End");       // Ramp end (top)
        arr.Add("RoadTechSlope2Straight"); // Mid-slope straight
        arr.Add("RoadTechBankLeft");
        arr.Add("RoadTechBankRight");
        arr.Add("RoadTechTiltLeft");
        arr.Add("RoadTechTiltRight");
        arr.Add("RoadTechLoop");            // Full loop-the-loop
        arr.Add("RoadTechWall");

        // ----------------------------------------------------------------
        // Dirt Roads
        // ----------------------------------------------------------------
        arr.Add("RoadDirtStraight");
        arr.Add("RoadDirtStraightX2");
        arr.Add("RoadDirtCurve2");
        arr.Add("RoadDirtSlope2Start");
        arr.Add("RoadDirtSlope2End");
        arr.Add("RoadDirtBankLeft");
        arr.Add("RoadDirtBankRight");

        // ----------------------------------------------------------------
        // Grass / Ice Roads
        // ----------------------------------------------------------------
        arr.Add("RoadIceStraight");
        arr.Add("RoadIceCurve2");

        // ----------------------------------------------------------------
        // Special / Gameplay blocks
        // ----------------------------------------------------------------
        arr.Add("StartLine");               // Mandatory: start gate
        arr.Add("FinishLine");              // Mandatory: finish gate
        arr.Add("Checkpoint");             // Checkpoint gate
        arr.Add("Turbo");                   // Speed boost pad
        arr.Add("TurboRamp");
        arr.Add("Bumper");
        arr.Add("ReactorBoost");            // Reactor boost (magnets)
        arr.Add("ReactorBoost2");
        arr.Add("SlowMotion");              // Slow-motion zone
        arr.Add("Fragile");                 // Fragile road surface
        arr.Add("NoBrakes");               // No-brakes zone
        arr.Add("NoEngine");               // No-engine zone

        // ----------------------------------------------------------------
        // Platform / Decoration
        // ----------------------------------------------------------------
        arr.Add("PlatformTechFloor");
        arr.Add("PlatformTechSlope2Start");
        arr.Add("PlatformTechSlope2End");
        arr.Add("PlatformDirtFloor");
        arr.Add("DecoHill");
        arr.Add("DecoWall");
        arr.Add("DecoTree");

        Json::Value@ data = Json::Object();
        data["blocks"] = arr;
        data["count"]  = int(arr.Length);
        data["note"]   = "Names are case-sensitive. Verify in-game if a block is not found.";

        return Commands::MakeSuccess(id, data);
    }

} // namespace BlockInventory
