-- Transparent Encounter Journal portraits for the boss list.
local AG = AdventureGuide
local PATH = "Interface\\AddOns\\AdventureGuide\\Media\\boss\\journal-"
local portraits = {
    NAXX = {
        ["15956"] = "naxx-15956",
        ["15953"] = "naxx-15953",
        ["15952"] = "naxx-15952",
        ["15954"] = "naxx-15954",
        ["15936"] = "naxx-15936",
        ["16011"] = "naxx-16011",
        ["16061"] = "naxx-16061",
        ["16060"] = "naxx-16060",
        ["the-four-horsemen"] = "naxx-the-four-horsemen",
        ["16028"] = "naxx-16028",
        ["15931"] = "naxx-15931",
        ["15932"] = "naxx-15932",
        ["15928"] = "naxx-15928",
        ["15989"] = "naxx-15989",
        ["15990"] = "naxx-15990",
    },
    OS = {
        ["28860"] = "os-28860",
        ["30452"] = "os-30452",
        ["30451"] = "os-30451",
        ["30449"] = "os-30449",
    },
    EOE = {
        ["28859"] = "eoe-28859",
    },
    ULD = {
        ["33113"] = "uld-33113",
        ["33118"] = "uld-33118",
        ["33186"] = "uld-33186",
        ["33293"] = "uld-33293",
        ["assembly-of-iron"] = "uld-assembly-of-iron",
        ["32930"] = "uld-32930",
        ["33515"] = "uld-33515",
        ["32845"] = "uld-32845",
        ["32865"] = "uld-32865",
        ["32906"] = "uld-32906",
        ["33350"] = "uld-33350",
        ["33271"] = "uld-33271",
        ["33288"] = "uld-33288",
        ["32871"] = "uld-32871",
    },
    TOC = {
        ["northrend-beasts"] = "toc-northrend-beasts",
        ["34780"] = "toc-34780",
        ["faction-champions"] = { Alliance = "toc-faction-champions-alliance", Horde = "toc-faction-champions-horde" },
        ["twin-val-kyr"] = "toc-twin-val-kyr",
        ["34564"] = "toc-34564",
    },
    ONY = {
        ["10184"] = "ony-10184",
    },
    RS = {
        ["39751"] = "rs-39751",
        ["39747"] = "rs-39747",
        ["39746"] = "rs-39746",
        ["39863"] = "rs-39863",
    },
    UK = {
        ["23953"] = "uk-23953",
        ["skarvald-and-dalronn"] = "uk-skarvald-and-dalronn",
        ["23954"] = "uk-23954",
    },
    NX = {
        ["faction-commander"] = { Alliance = "nx-faction-commander-alliance", Horde = "nx-faction-commander-horde" },
        ["26731"] = "nx-26731",
        ["26763"] = "nx-26763",
        ["26794"] = "nx-26794",
        ["26723"] = "nx-26723",
    },
    AN = {
        ["28684"] = "an-28684",
        ["28921"] = "an-28921",
        ["29120"] = "an-29120",
    },
    AK = {
        ["29309"] = "ak-29309",
        ["29308"] = "ak-29308",
        ["29310"] = "ak-29310",
        ["30258"] = "ak-30258",
        ["29311"] = "ak-29311",
    },
    DTK = {
        ["26630"] = "dtk-26630",
        ["26631"] = "dtk-26631",
        ["27483"] = "dtk-27483",
        ["26632"] = "dtk-26632",
    },
    VH = {
        ["29315"] = "vh-29315",
        ["29316"] = "vh-29316",
        ["29312"] = "vh-29312",
        ["29313"] = "vh-29313",
        ["29266"] = "vh-29266",
        ["29314"] = "vh-29314",
        ["31134"] = "vh-31134",
    },
    GD = {
        ["29304"] = "gd-29304",
        ["29307"] = "gd-29307",
        ["29305"] = "gd-29305",
        ["29932"] = "gd-29932",
        ["29306"] = "gd-29306",
    },
    HOS = {
        ["27977"] = "hos-27977",
        ["27975"] = "hos-27975",
        ["tribunal-of-ages"] = "hos-tribunal-of-ages",
        ["27978"] = "hos-27978",
    },
    HOL = {
        ["28586"] = "hol-28586",
        ["28587"] = "hol-28587",
        ["28546"] = "hol-28546",
        ["28923"] = "hol-28923",
    },
    OC = {
        ["27654"] = "oc-27654",
        ["27447"] = "oc-27447",
        ["27655"] = "oc-27655",
        ["27656"] = "oc-27656",
    },
    UP = {
        ["26668"] = "up-26668",
        ["26687"] = "up-26687",
        ["26693"] = "up-26693",
        ["26861"] = "up-26861",
    },
    COS = {
        ["26529"] = "cos-26529",
        ["26530"] = "cos-26530",
        ["26532"] = "cos-26532",
        ["32273"] = "cos-32273",
        ["26533"] = "cos-26533",
    },
    TC = {
        ["grand-champions"] = { Alliance = "tc-grand-champions-alliance", Horde = "tc-grand-champions-horde" },
        ["35119"] = "tc-35119",
        ["34928"] = "tc-34928",
        ["35451"] = "tc-35451",
    },
    FOS = {
        ["36497"] = "fos-36497",
        ["36502"] = "fos-36502",
    },
    POS = {
        ["36494"] = "pos-36494",
        ["36476"] = "pos-36476",
        ["36658"] = "pos-36658",
    },
    HOR = {
        ["38112"] = "hor-38112",
        ["38113"] = "hor-38113",
        ["37226"] = "hor-37226",
    },
}

local function picture(filename)
    return { tex = PATH .. filename .. ".tga", w = 128, h = 64 }
end

for _, instances in ipairs({ AG.raids, AG.dungeons }) do
    for _, instance in ipairs(instances) do
        local instanceArt = portraits[instance.key]
        if instanceArt then
            instance.hasBossArt = true
            for _, boss in ipairs(instance.bosses) do
                local art = instanceArt[boss.key or tostring(boss.npc)]
                if type(art) == "string" then
                    boss.listPic = picture(art)
                elseif type(art) == "table" then
                    boss.listPicByEnemy = { Alliance = picture(art.Alliance), Horde = picture(art.Horde) }
                end
            end
        end
    end
end
