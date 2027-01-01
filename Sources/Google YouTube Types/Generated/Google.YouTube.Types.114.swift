import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRating: Hashable, Sendable, JSON.Coded {
        @Named("acbRating")
        public var acbRating: Google.YouTube.ContentRating.AcbRating?
        @Named("agcomRating")
        public var agcomRating: Google.YouTube.ContentRating.AgcomRating?
        @Named("anatelRating")
        public var anatelRating: Google.YouTube.ContentRating.AnatelRating?
        @Named("bbfcRating")
        public var bbfcRating: Google.YouTube.ContentRating.BbfcRating?
        @Named("bfvcRating")
        public var bfvcRating: Google.YouTube.ContentRating.BfvcRating?
        @Named("bmukkRating")
        public var bmukkRating: Google.YouTube.ContentRating.BmukkRating?
        @Named("catvRating")
        public var catvRating: Google.YouTube.ContentRating.CatvRating?
        @Named("catvfrRating")
        public var catvfrRating: Google.YouTube.ContentRating.CatvfrRating?
        @Named("cbfcRating")
        public var cbfcRating: Google.YouTube.ContentRating.CbfcRating?
        @Named("cccRating")
        public var cccRating: Google.YouTube.ContentRating.CccRating?
        @Named("cceRating")
        public var cceRating: Google.YouTube.ContentRating.CceRating?
        @Named("chfilmRating")
        public var chfilmRating: Google.YouTube.ContentRating.ChfilmRating?
        @Named("chvrsRating")
        public var chvrsRating: Google.YouTube.ContentRating.ChvrsRating?
        @Named("cicfRating")
        public var cicfRating: Google.YouTube.ContentRating.CicfRating?
        @Named("cnaRating")
        public var cnaRating: Google.YouTube.ContentRating.CnaRating?
        @Named("cncRating")
        public var cncRating: Google.YouTube.ContentRating.CncRating?
        @Named("csaRating")
        public var csaRating: Google.YouTube.ContentRating.CsaRating?
        @Named("cscfRating")
        public var cscfRating: Google.YouTube.ContentRating.CscfRating?
        @Named("czfilmRating")
        public var czfilmRating: Google.YouTube.ContentRating.CzfilmRating?
        @Named("djctqRating")
        public var djctqRating: Google.YouTube.ContentRating.DjctqRating?
        @Named("djctqRatingReasons")
        public var djctqRatingReasons: [Google.YouTube.ContentRating.DjctqRatingReasons]?
        @Named("ecbmctRating")
        public var ecbmctRating: Google.YouTube.ContentRating.EcbmctRating?
        @Named("eefilmRating")
        public var eefilmRating: Google.YouTube.ContentRating.EefilmRating?
        @Named("egfilmRating")
        public var egfilmRating: Google.YouTube.ContentRating.EgfilmRating?
        @Named("eirinRating")
        public var eirinRating: Google.YouTube.ContentRating.EirinRating?
        @Named("fcbmRating")
        public var fcbmRating: Google.YouTube.ContentRating.FcbmRating?
        @Named("fcoRating")
        public var fcoRating: Google.YouTube.ContentRating.FcoRating?
        @Named("fmocRating")
        public var fmocRating: Google.YouTube.ContentRating.FmocRating?
        @Named("fpbRating")
        public var fpbRating: Google.YouTube.ContentRating.FpbRating?
        @Named("fpbRatingReasons")
        public var fpbRatingReasons: [Google.YouTube.ContentRating.FpbRatingReasons]?
        @Named("fskRating")
        public var fskRating: Google.YouTube.ContentRating.FskRating?
        @Named("grfilmRating")
        public var grfilmRating: Google.YouTube.ContentRating.GrfilmRating?
        @Named("icaaRating")
        public var icaaRating: Google.YouTube.ContentRating.IcaaRating?
        @Named("ifcoRating")
        public var ifcoRating: Google.YouTube.ContentRating.IfcoRating?
        @Named("ilfilmRating")
        public var ilfilmRating: Google.YouTube.ContentRating.IlfilmRating?
        @Named("incaaRating")
        public var incaaRating: Google.YouTube.ContentRating.IncaaRating?
        @Named("kfcbRating")
        public var kfcbRating: Google.YouTube.ContentRating.KfcbRating?
        @Named("kijkwijzerRating")
        public var kijkwijzerRating: Google.YouTube.ContentRating.KijkwijzerRating?
        @Named("kmrbRating")
        public var kmrbRating: Google.YouTube.ContentRating.KmrbRating?
        @Named("lsfRating")
        public var lsfRating: Google.YouTube.ContentRating.LsfRating?
        @Named("mccaaRating")
        public var mccaaRating: Google.YouTube.ContentRating.MccaaRating?
        @Named("mccypRating")
        public var mccypRating: Google.YouTube.ContentRating.MccypRating?
        @Named("mcstRating")
        public var mcstRating: Google.YouTube.ContentRating.McstRating?
        @Named("mdaRating")
        public var mdaRating: Google.YouTube.ContentRating.MdaRating?
        @Named("medietilsynetRating")
        public var medietilsynetRating: Google.YouTube.ContentRating.MedietilsynetRating?
        @Named("mekuRating")
        public var mekuRating: Google.YouTube.ContentRating.MekuRating?
        @Named("menaMpaaRating")
        public var menaMpaaRating: Google.YouTube.ContentRating.MenaMpaaRating?
        @Named("mibacRating")
        public var mibacRating: Google.YouTube.ContentRating.MibacRating?
        @Named("mocRating")
        public var mocRating: Google.YouTube.ContentRating.MocRating?
        @Named("moctwRating")
        public var moctwRating: Google.YouTube.ContentRating.MoctwRating?
        @Named("mpaaRating")
        public var mpaaRating: Google.YouTube.ContentRating.MpaaRating?
        @Named("mpaatRating")
        public var mpaatRating: Google.YouTube.ContentRating.MpaatRating?
        @Named("mtrcbRating")
        public var mtrcbRating: Google.YouTube.ContentRating.MtrcbRating?
        @Named("nbcRating")
        public var nbcRating: Google.YouTube.ContentRating.NbcRating?
        @Named("nbcplRating")
        public var nbcplRating: Google.YouTube.ContentRating.NbcplRating?
        @Named("nfrcRating")
        public var nfrcRating: Google.YouTube.ContentRating.NfrcRating?
        @Named("nfvcbRating")
        public var nfvcbRating: Google.YouTube.ContentRating.NfvcbRating?
        @Named("nkclvRating")
        public var nkclvRating: Google.YouTube.ContentRating.NkclvRating?
        @Named("nmcRating")
        public var nmcRating: Google.YouTube.ContentRating.NmcRating?
        @Named("oflcRating")
        public var oflcRating: Google.YouTube.ContentRating.OflcRating?
        @Named("pefilmRating")
        public var pefilmRating: Google.YouTube.ContentRating.PefilmRating?
        @Named("rcnofRating")
        public var rcnofRating: Google.YouTube.ContentRating.RcnofRating?
        @Named("resorteviolenciaRating")
        public var resorteviolenciaRating: Google.YouTube.ContentRating.ResorteviolenciaRating?
        @Named("rtcRating")
        public var rtcRating: Google.YouTube.ContentRating.RtcRating?
        @Named("rteRating")
        public var rteRating: Google.YouTube.ContentRating.RteRating?
        @Named("russiaRating")
        public var russiaRating: Google.YouTube.ContentRating.RussiaRating?
        @Named("skfilmRating")
        public var skfilmRating: Google.YouTube.ContentRating.SkfilmRating?
        @Named("smaisRating")
        public var smaisRating: Google.YouTube.ContentRating.SmaisRating?
        @Named("smsaRating")
        public var smsaRating: Google.YouTube.ContentRating.SmsaRating?
        @Named("tvpgRating")
        public var tvpgRating: Google.YouTube.ContentRating.TvpgRating?
        @Named("ytRating")
        public var ytRating: Google.YouTube.ContentRating.YtRating?

        @inline(never)
        public init(
            acbRating: Google.YouTube.ContentRating.AcbRating? = nil,
            agcomRating: Google.YouTube.ContentRating.AgcomRating? = nil,
            anatelRating: Google.YouTube.ContentRating.AnatelRating? = nil,
            bbfcRating: Google.YouTube.ContentRating.BbfcRating? = nil,
            bfvcRating: Google.YouTube.ContentRating.BfvcRating? = nil,
            bmukkRating: Google.YouTube.ContentRating.BmukkRating? = nil,
            catvRating: Google.YouTube.ContentRating.CatvRating? = nil,
            catvfrRating: Google.YouTube.ContentRating.CatvfrRating? = nil,
            cbfcRating: Google.YouTube.ContentRating.CbfcRating? = nil,
            cccRating: Google.YouTube.ContentRating.CccRating? = nil,
            cceRating: Google.YouTube.ContentRating.CceRating? = nil,
            chfilmRating: Google.YouTube.ContentRating.ChfilmRating? = nil,
            chvrsRating: Google.YouTube.ContentRating.ChvrsRating? = nil,
            cicfRating: Google.YouTube.ContentRating.CicfRating? = nil,
            cnaRating: Google.YouTube.ContentRating.CnaRating? = nil,
            cncRating: Google.YouTube.ContentRating.CncRating? = nil,
            csaRating: Google.YouTube.ContentRating.CsaRating? = nil,
            cscfRating: Google.YouTube.ContentRating.CscfRating? = nil,
            czfilmRating: Google.YouTube.ContentRating.CzfilmRating? = nil,
            djctqRating: Google.YouTube.ContentRating.DjctqRating? = nil,
            djctqRatingReasons: [Google.YouTube.ContentRating.DjctqRatingReasons]? = nil,
            ecbmctRating: Google.YouTube.ContentRating.EcbmctRating? = nil,
            eefilmRating: Google.YouTube.ContentRating.EefilmRating? = nil,
            egfilmRating: Google.YouTube.ContentRating.EgfilmRating? = nil,
            eirinRating: Google.YouTube.ContentRating.EirinRating? = nil,
            fcbmRating: Google.YouTube.ContentRating.FcbmRating? = nil,
            fcoRating: Google.YouTube.ContentRating.FcoRating? = nil,
            fmocRating: Google.YouTube.ContentRating.FmocRating? = nil,
            fpbRating: Google.YouTube.ContentRating.FpbRating? = nil,
            fpbRatingReasons: [Google.YouTube.ContentRating.FpbRatingReasons]? = nil,
            fskRating: Google.YouTube.ContentRating.FskRating? = nil,
            grfilmRating: Google.YouTube.ContentRating.GrfilmRating? = nil,
            icaaRating: Google.YouTube.ContentRating.IcaaRating? = nil,
            ifcoRating: Google.YouTube.ContentRating.IfcoRating? = nil,
            ilfilmRating: Google.YouTube.ContentRating.IlfilmRating? = nil,
            incaaRating: Google.YouTube.ContentRating.IncaaRating? = nil,
            kfcbRating: Google.YouTube.ContentRating.KfcbRating? = nil,
            kijkwijzerRating: Google.YouTube.ContentRating.KijkwijzerRating? = nil,
            kmrbRating: Google.YouTube.ContentRating.KmrbRating? = nil,
            lsfRating: Google.YouTube.ContentRating.LsfRating? = nil,
            mccaaRating: Google.YouTube.ContentRating.MccaaRating? = nil,
            mccypRating: Google.YouTube.ContentRating.MccypRating? = nil,
            mcstRating: Google.YouTube.ContentRating.McstRating? = nil,
            mdaRating: Google.YouTube.ContentRating.MdaRating? = nil,
            medietilsynetRating: Google.YouTube.ContentRating.MedietilsynetRating? = nil,
            mekuRating: Google.YouTube.ContentRating.MekuRating? = nil,
            menaMpaaRating: Google.YouTube.ContentRating.MenaMpaaRating? = nil,
            mibacRating: Google.YouTube.ContentRating.MibacRating? = nil,
            mocRating: Google.YouTube.ContentRating.MocRating? = nil,
            moctwRating: Google.YouTube.ContentRating.MoctwRating? = nil,
            mpaaRating: Google.YouTube.ContentRating.MpaaRating? = nil,
            mpaatRating: Google.YouTube.ContentRating.MpaatRating? = nil,
            mtrcbRating: Google.YouTube.ContentRating.MtrcbRating? = nil,
            nbcRating: Google.YouTube.ContentRating.NbcRating? = nil,
            nbcplRating: Google.YouTube.ContentRating.NbcplRating? = nil,
            nfrcRating: Google.YouTube.ContentRating.NfrcRating? = nil,
            nfvcbRating: Google.YouTube.ContentRating.NfvcbRating? = nil,
            nkclvRating: Google.YouTube.ContentRating.NkclvRating? = nil,
            nmcRating: Google.YouTube.ContentRating.NmcRating? = nil,
            oflcRating: Google.YouTube.ContentRating.OflcRating? = nil,
            pefilmRating: Google.YouTube.ContentRating.PefilmRating? = nil,
            rcnofRating: Google.YouTube.ContentRating.RcnofRating? = nil,
            resorteviolenciaRating: Google.YouTube.ContentRating.ResorteviolenciaRating? = nil,
            rtcRating: Google.YouTube.ContentRating.RtcRating? = nil,
            rteRating: Google.YouTube.ContentRating.RteRating? = nil,
            russiaRating: Google.YouTube.ContentRating.RussiaRating? = nil,
            skfilmRating: Google.YouTube.ContentRating.SkfilmRating? = nil,
            smaisRating: Google.YouTube.ContentRating.SmaisRating? = nil,
            smsaRating: Google.YouTube.ContentRating.SmsaRating? = nil,
            tvpgRating: Google.YouTube.ContentRating.TvpgRating? = nil,
            ytRating: Google.YouTube.ContentRating.YtRating? = nil
        ) {
            self.acbRating = acbRating
            self.agcomRating = agcomRating
            self.anatelRating = anatelRating
            self.bbfcRating = bbfcRating
            self.bfvcRating = bfvcRating
            self.bmukkRating = bmukkRating
            self.catvRating = catvRating
            self.catvfrRating = catvfrRating
            self.cbfcRating = cbfcRating
            self.cccRating = cccRating
            self.cceRating = cceRating
            self.chfilmRating = chfilmRating
            self.chvrsRating = chvrsRating
            self.cicfRating = cicfRating
            self.cnaRating = cnaRating
            self.cncRating = cncRating
            self.csaRating = csaRating
            self.cscfRating = cscfRating
            self.czfilmRating = czfilmRating
            self.djctqRating = djctqRating
            self.djctqRatingReasons = djctqRatingReasons
            self.ecbmctRating = ecbmctRating
            self.eefilmRating = eefilmRating
            self.egfilmRating = egfilmRating
            self.eirinRating = eirinRating
            self.fcbmRating = fcbmRating
            self.fcoRating = fcoRating
            self.fmocRating = fmocRating
            self.fpbRating = fpbRating
            self.fpbRatingReasons = fpbRatingReasons
            self.fskRating = fskRating
            self.grfilmRating = grfilmRating
            self.icaaRating = icaaRating
            self.ifcoRating = ifcoRating
            self.ilfilmRating = ilfilmRating
            self.incaaRating = incaaRating
            self.kfcbRating = kfcbRating
            self.kijkwijzerRating = kijkwijzerRating
            self.kmrbRating = kmrbRating
            self.lsfRating = lsfRating
            self.mccaaRating = mccaaRating
            self.mccypRating = mccypRating
            self.mcstRating = mcstRating
            self.mdaRating = mdaRating
            self.medietilsynetRating = medietilsynetRating
            self.mekuRating = mekuRating
            self.menaMpaaRating = menaMpaaRating
            self.mibacRating = mibacRating
            self.mocRating = mocRating
            self.moctwRating = moctwRating
            self.mpaaRating = mpaaRating
            self.mpaatRating = mpaatRating
            self.mtrcbRating = mtrcbRating
            self.nbcRating = nbcRating
            self.nbcplRating = nbcplRating
            self.nfrcRating = nfrcRating
            self.nfvcbRating = nfvcbRating
            self.nkclvRating = nkclvRating
            self.nmcRating = nmcRating
            self.oflcRating = oflcRating
            self.pefilmRating = pefilmRating
            self.rcnofRating = rcnofRating
            self.resorteviolenciaRating = resorteviolenciaRating
            self.rtcRating = rtcRating
            self.rteRating = rteRating
            self.russiaRating = russiaRating
            self.skfilmRating = skfilmRating
            self.smaisRating = smaisRating
            self.smsaRating = smsaRating
            self.tvpgRating = tvpgRating
            self.ytRating = ytRating
        }
    }
}

extension Google.YouTube.ContentRating.AcbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acbUnspecified": .acbUnspecified
            case "acbE": .acbE
            case "acbP": .acbP
            case "acbC": .acbC
            case "acbG": .acbG
            case "acbPg": .acbPg
            case "acbM": .acbM
            case "acbMa15plus": .acbMa15plus
            case "acbR18plus": .acbR18plus
            case "acbUnrated": .acbUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acbUnspecified: "acbUnspecified"
        case .acbE: "acbE"
        case .acbP: "acbP"
        case .acbC: "acbC"
        case .acbG: "acbG"
        case .acbPg: "acbPg"
        case .acbM: "acbM"
        case .acbMa15plus: "acbMa15plus"
        case .acbR18plus: "acbR18plus"
        case .acbUnrated: "acbUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.AgcomRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agcomUnspecified": .agcomUnspecified
            case "agcomT": .agcomT
            case "agcomVm14": .agcomVm14
            case "agcomVm18": .agcomVm18
            case "agcomUnrated": .agcomUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agcomUnspecified: "agcomUnspecified"
        case .agcomT: "agcomT"
        case .agcomVm14: "agcomVm14"
        case .agcomVm18: "agcomVm18"
        case .agcomUnrated: "agcomUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.AnatelRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anatelUnspecified": .anatelUnspecified
            case "anatelF": .anatelF
            case "anatelI": .anatelI
            case "anatelI7": .anatelI7
            case "anatelI10": .anatelI10
            case "anatelI12": .anatelI12
            case "anatelR": .anatelR
            case "anatelA": .anatelA
            case "anatelUnrated": .anatelUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anatelUnspecified: "anatelUnspecified"
        case .anatelF: "anatelF"
        case .anatelI: "anatelI"
        case .anatelI7: "anatelI7"
        case .anatelI10: "anatelI10"
        case .anatelI12: "anatelI12"
        case .anatelR: "anatelR"
        case .anatelA: "anatelA"
        case .anatelUnrated: "anatelUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.BbfcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bbfcUnspecified": .bbfcUnspecified
            case "bbfcU": .bbfcU
            case "bbfcPg": .bbfcPg
            case "bbfc12a": .bbfc12a
            case "bbfc12": .bbfc12
            case "bbfc15": .bbfc15
            case "bbfc18": .bbfc18
            case "bbfcR18": .bbfcR18
            case "bbfcUnrated": .bbfcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bbfcUnspecified: "bbfcUnspecified"
        case .bbfcU: "bbfcU"
        case .bbfcPg: "bbfcPg"
        case .bbfc12a: "bbfc12a"
        case .bbfc12: "bbfc12"
        case .bbfc15: "bbfc15"
        case .bbfc18: "bbfc18"
        case .bbfcR18: "bbfcR18"
        case .bbfcUnrated: "bbfcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.BfvcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bfvcUnspecified": .bfvcUnspecified
            case "bfvcG": .bfvcG
            case "bfvcE": .bfvcE
            case "bfvc13": .bfvc13
            case "bfvc15": .bfvc15
            case "bfvc18": .bfvc18
            case "bfvc20": .bfvc20
            case "bfvcB": .bfvcB
            case "bfvcUnrated": .bfvcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bfvcUnspecified: "bfvcUnspecified"
        case .bfvcG: "bfvcG"
        case .bfvcE: "bfvcE"
        case .bfvc13: "bfvc13"
        case .bfvc15: "bfvc15"
        case .bfvc18: "bfvc18"
        case .bfvc20: "bfvc20"
        case .bfvcB: "bfvcB"
        case .bfvcUnrated: "bfvcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.BmukkRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bmukkUnspecified": .bmukkUnspecified
            case "bmukkAa": .bmukkAa
            case "bmukk6": .bmukk6
            case "bmukk8": .bmukk8
            case "bmukk10": .bmukk10
            case "bmukk12": .bmukk12
            case "bmukk14": .bmukk14
            case "bmukk16": .bmukk16
            case "bmukkUnrated": .bmukkUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bmukkUnspecified: "bmukkUnspecified"
        case .bmukkAa: "bmukkAa"
        case .bmukk6: "bmukk6"
        case .bmukk8: "bmukk8"
        case .bmukk10: "bmukk10"
        case .bmukk12: "bmukk12"
        case .bmukk14: "bmukk14"
        case .bmukk16: "bmukk16"
        case .bmukkUnrated: "bmukkUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CatvRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "catvUnspecified": .catvUnspecified
            case "catvC": .catvC
            case "catvC8": .catvC8
            case "catvG": .catvG
            case "catvPg": .catvPg
            case "catv14plus": .catv14plus
            case "catv18plus": .catv18plus
            case "catvUnrated": .catvUnrated
            case "catvE": .catvE
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catvUnspecified: "catvUnspecified"
        case .catvC: "catvC"
        case .catvC8: "catvC8"
        case .catvG: "catvG"
        case .catvPg: "catvPg"
        case .catv14plus: "catv14plus"
        case .catv18plus: "catv18plus"
        case .catvUnrated: "catvUnrated"
        case .catvE: "catvE"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CatvfrRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "catvfrUnspecified": .catvfrUnspecified
            case "catvfrG": .catvfrG
            case "catvfr8plus": .catvfr8plus
            case "catvfr13plus": .catvfr13plus
            case "catvfr16plus": .catvfr16plus
            case "catvfr18plus": .catvfr18plus
            case "catvfrUnrated": .catvfrUnrated
            case "catvfrE": .catvfrE
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catvfrUnspecified: "catvfrUnspecified"
        case .catvfrG: "catvfrG"
        case .catvfr8plus: "catvfr8plus"
        case .catvfr13plus: "catvfr13plus"
        case .catvfr16plus: "catvfr16plus"
        case .catvfr18plus: "catvfr18plus"
        case .catvfrUnrated: "catvfrUnrated"
        case .catvfrE: "catvfrE"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CbfcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cbfcUnspecified": .cbfcUnspecified
            case "cbfcU": .cbfcU
            case "cbfcUA": .cbfcUa
            case "cbfcUA7plus": .cbfcUa7plus
            case "cbfcUA13plus": .cbfcUa13plus
            case "cbfcUA16plus": .cbfcUa16plus
            case "cbfcA": .cbfcA
            case "cbfcS": .cbfcS
            case "cbfcUnrated": .cbfcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cbfcUnspecified: "cbfcUnspecified"
        case .cbfcU: "cbfcU"
        case .cbfcUa: "cbfcUA"
        case .cbfcUa7plus: "cbfcUA7plus"
        case .cbfcUa13plus: "cbfcUA13plus"
        case .cbfcUa16plus: "cbfcUA16plus"
        case .cbfcA: "cbfcA"
        case .cbfcS: "cbfcS"
        case .cbfcUnrated: "cbfcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CccRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cccUnspecified": .cccUnspecified
            case "cccTe": .cccTe
            case "ccc6": .ccc6
            case "ccc14": .ccc14
            case "ccc18": .ccc18
            case "ccc18v": .ccc18v
            case "ccc18s": .ccc18s
            case "cccUnrated": .cccUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cccUnspecified: "cccUnspecified"
        case .cccTe: "cccTe"
        case .ccc6: "ccc6"
        case .ccc14: "ccc14"
        case .ccc18: "ccc18"
        case .ccc18v: "ccc18v"
        case .ccc18s: "ccc18s"
        case .cccUnrated: "cccUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CceRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cceUnspecified": .cceUnspecified
            case "cceM4": .cceM4
            case "cceM6": .cceM6
            case "cceM12": .cceM12
            case "cceM16": .cceM16
            case "cceM18": .cceM18
            case "cceUnrated": .cceUnrated
            case "cceM14": .cceM14
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cceUnspecified: "cceUnspecified"
        case .cceM4: "cceM4"
        case .cceM6: "cceM6"
        case .cceM12: "cceM12"
        case .cceM16: "cceM16"
        case .cceM18: "cceM18"
        case .cceUnrated: "cceUnrated"
        case .cceM14: "cceM14"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.ChfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chfilmUnspecified": .chfilmUnspecified
            case "chfilm0": .chfilm0
            case "chfilm6": .chfilm6
            case "chfilm12": .chfilm12
            case "chfilm16": .chfilm16
            case "chfilm18": .chfilm18
            case "chfilmUnrated": .chfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chfilmUnspecified: "chfilmUnspecified"
        case .chfilm0: "chfilm0"
        case .chfilm6: "chfilm6"
        case .chfilm12: "chfilm12"
        case .chfilm16: "chfilm16"
        case .chfilm18: "chfilm18"
        case .chfilmUnrated: "chfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.ChvrsRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chvrsUnspecified": .chvrsUnspecified
            case "chvrsG": .chvrsG
            case "chvrsPg": .chvrsPg
            case "chvrs14a": .chvrs14a
            case "chvrs18a": .chvrs18a
            case "chvrsR": .chvrsR
            case "chvrsE": .chvrsE
            case "chvrsUnrated": .chvrsUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chvrsUnspecified: "chvrsUnspecified"
        case .chvrsG: "chvrsG"
        case .chvrsPg: "chvrsPg"
        case .chvrs14a: "chvrs14a"
        case .chvrs18a: "chvrs18a"
        case .chvrsR: "chvrsR"
        case .chvrsE: "chvrsE"
        case .chvrsUnrated: "chvrsUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CicfRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cicfUnspecified": .cicfUnspecified
            case "cicfE": .cicfE
            case "cicfKtEa": .cicfKtEa
            case "cicfKntEna": .cicfKntEna
            case "cicfUnrated": .cicfUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cicfUnspecified: "cicfUnspecified"
        case .cicfE: "cicfE"
        case .cicfKtEa: "cicfKtEa"
        case .cicfKntEna: "cicfKntEna"
        case .cicfUnrated: "cicfUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CnaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cnaUnspecified": .cnaUnspecified
            case "cnaAp": .cnaAp
            case "cna12": .cna12
            case "cna15": .cna15
            case "cna18": .cna18
            case "cna18plus": .cna18plus
            case "cnaUnrated": .cnaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cnaUnspecified: "cnaUnspecified"
        case .cnaAp: "cnaAp"
        case .cna12: "cna12"
        case .cna15: "cna15"
        case .cna18: "cna18"
        case .cna18plus: "cna18plus"
        case .cnaUnrated: "cnaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CncRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cncUnspecified": .cncUnspecified
            case "cncT": .cncT
            case "cnc10": .cnc10
            case "cnc12": .cnc12
            case "cnc16": .cnc16
            case "cnc18": .cnc18
            case "cncE": .cncE
            case "cncInterdiction": .cncInterdiction
            case "cncUnrated": .cncUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cncUnspecified: "cncUnspecified"
        case .cncT: "cncT"
        case .cnc10: "cnc10"
        case .cnc12: "cnc12"
        case .cnc16: "cnc16"
        case .cnc18: "cnc18"
        case .cncE: "cncE"
        case .cncInterdiction: "cncInterdiction"
        case .cncUnrated: "cncUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CsaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "csaUnspecified": .csaUnspecified
            case "csaT": .csaT
            case "csa10": .csa10
            case "csa12": .csa12
            case "csa16": .csa16
            case "csa18": .csa18
            case "csaInterdiction": .csaInterdiction
            case "csaUnrated": .csaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csaUnspecified: "csaUnspecified"
        case .csaT: "csaT"
        case .csa10: "csa10"
        case .csa12: "csa12"
        case .csa16: "csa16"
        case .csa18: "csa18"
        case .csaInterdiction: "csaInterdiction"
        case .csaUnrated: "csaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CscfRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cscfUnspecified": .cscfUnspecified
            case "cscfAl": .cscfAl
            case "cscfA": .cscfA
            case "cscf6": .cscf6
            case "cscf9": .cscf9
            case "cscf12": .cscf12
            case "cscf16": .cscf16
            case "cscf18": .cscf18
            case "cscfUnrated": .cscfUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cscfUnspecified: "cscfUnspecified"
        case .cscfAl: "cscfAl"
        case .cscfA: "cscfA"
        case .cscf6: "cscf6"
        case .cscf9: "cscf9"
        case .cscf12: "cscf12"
        case .cscf16: "cscf16"
        case .cscf18: "cscf18"
        case .cscfUnrated: "cscfUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.CzfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "czfilmUnspecified": .czfilmUnspecified
            case "czfilmU": .czfilmU
            case "czfilm12": .czfilm12
            case "czfilm14": .czfilm14
            case "czfilm18": .czfilm18
            case "czfilmUnrated": .czfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .czfilmUnspecified: "czfilmUnspecified"
        case .czfilmU: "czfilmU"
        case .czfilm12: "czfilm12"
        case .czfilm14: "czfilm14"
        case .czfilm18: "czfilm18"
        case .czfilmUnrated: "czfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.DjctqRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "djctqUnspecified": .djctqUnspecified
            case "djctqL": .djctqL
            case "djctq10": .djctq10
            case "djctq12": .djctq12
            case "djctq14": .djctq14
            case "djctq16": .djctq16
            case "djctq18": .djctq18
            case "djctqEr": .djctqEr
            case "djctqL10": .djctqL10
            case "djctqL12": .djctqL12
            case "djctqL14": .djctqL14
            case "djctqL16": .djctqL16
            case "djctqL18": .djctqL18
            case "djctq1012": .djctq1012
            case "djctq1014": .djctq1014
            case "djctq1016": .djctq1016
            case "djctq1018": .djctq1018
            case "djctq1214": .djctq1214
            case "djctq1216": .djctq1216
            case "djctq1218": .djctq1218
            case "djctq1416": .djctq1416
            case "djctq1418": .djctq1418
            case "djctq1618": .djctq1618
            case "djctqUnrated": .djctqUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .djctqUnspecified: "djctqUnspecified"
        case .djctqL: "djctqL"
        case .djctq10: "djctq10"
        case .djctq12: "djctq12"
        case .djctq14: "djctq14"
        case .djctq16: "djctq16"
        case .djctq18: "djctq18"
        case .djctqEr: "djctqEr"
        case .djctqL10: "djctqL10"
        case .djctqL12: "djctqL12"
        case .djctqL14: "djctqL14"
        case .djctqL16: "djctqL16"
        case .djctqL18: "djctqL18"
        case .djctq1012: "djctq1012"
        case .djctq1014: "djctq1014"
        case .djctq1016: "djctq1016"
        case .djctq1018: "djctq1018"
        case .djctq1214: "djctq1214"
        case .djctq1216: "djctq1216"
        case .djctq1218: "djctq1218"
        case .djctq1416: "djctq1416"
        case .djctq1418: "djctq1418"
        case .djctq1618: "djctq1618"
        case .djctqUnrated: "djctqUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.DjctqRatingReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "djctqRatingReasonUnspecified": .djctqRatingReasonUnspecified
            case "djctqViolence": .djctqViolence
            case "djctqExtremeViolence": .djctqExtremeViolence
            case "djctqSexualContent": .djctqSexualContent
            case "djctqNudity": .djctqNudity
            case "djctqSex": .djctqSex
            case "djctqExplicitSex": .djctqExplicitSex
            case "djctqDrugs": .djctqDrugs
            case "djctqLegalDrugs": .djctqLegalDrugs
            case "djctqIllegalDrugs": .djctqIllegalDrugs
            case "djctqInappropriateLanguage": .djctqInappropriateLanguage
            case "djctqCriminalActs": .djctqCriminalActs
            case "djctqImpactingContent": .djctqImpactingContent
            case "djctqFear": .djctqFear
            case "djctqMedicalProcedures": .djctqMedicalProcedures
            case "djctqSensitiveTopics": .djctqSensitiveTopics
            case "djctqFantasyViolence": .djctqFantasyViolence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .djctqRatingReasonUnspecified: "djctqRatingReasonUnspecified"
        case .djctqViolence: "djctqViolence"
        case .djctqExtremeViolence: "djctqExtremeViolence"
        case .djctqSexualContent: "djctqSexualContent"
        case .djctqNudity: "djctqNudity"
        case .djctqSex: "djctqSex"
        case .djctqExplicitSex: "djctqExplicitSex"
        case .djctqDrugs: "djctqDrugs"
        case .djctqLegalDrugs: "djctqLegalDrugs"
        case .djctqIllegalDrugs: "djctqIllegalDrugs"
        case .djctqInappropriateLanguage: "djctqInappropriateLanguage"
        case .djctqCriminalActs: "djctqCriminalActs"
        case .djctqImpactingContent: "djctqImpactingContent"
        case .djctqFear: "djctqFear"
        case .djctqMedicalProcedures: "djctqMedicalProcedures"
        case .djctqSensitiveTopics: "djctqSensitiveTopics"
        case .djctqFantasyViolence: "djctqFantasyViolence"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.EcbmctRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ecbmctUnspecified": .ecbmctUnspecified
            case "ecbmctG": .ecbmctG
            case "ecbmct7a": .ecbmct7a
            case "ecbmct7plus": .ecbmct7plus
            case "ecbmct13a": .ecbmct13a
            case "ecbmct13plus": .ecbmct13plus
            case "ecbmct15a": .ecbmct15a
            case "ecbmct15plus": .ecbmct15plus
            case "ecbmct18plus": .ecbmct18plus
            case "ecbmctUnrated": .ecbmctUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecbmctUnspecified: "ecbmctUnspecified"
        case .ecbmctG: "ecbmctG"
        case .ecbmct7a: "ecbmct7a"
        case .ecbmct7plus: "ecbmct7plus"
        case .ecbmct13a: "ecbmct13a"
        case .ecbmct13plus: "ecbmct13plus"
        case .ecbmct15a: "ecbmct15a"
        case .ecbmct15plus: "ecbmct15plus"
        case .ecbmct18plus: "ecbmct18plus"
        case .ecbmctUnrated: "ecbmctUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.EefilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eefilmUnspecified": .eefilmUnspecified
            case "eefilmPere": .eefilmPere
            case "eefilmL": .eefilmL
            case "eefilmMs6": .eefilmMs6
            case "eefilmK6": .eefilmK6
            case "eefilmMs12": .eefilmMs12
            case "eefilmK12": .eefilmK12
            case "eefilmK14": .eefilmK14
            case "eefilmK16": .eefilmK16
            case "eefilmUnrated": .eefilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eefilmUnspecified: "eefilmUnspecified"
        case .eefilmPere: "eefilmPere"
        case .eefilmL: "eefilmL"
        case .eefilmMs6: "eefilmMs6"
        case .eefilmK6: "eefilmK6"
        case .eefilmMs12: "eefilmMs12"
        case .eefilmK12: "eefilmK12"
        case .eefilmK14: "eefilmK14"
        case .eefilmK16: "eefilmK16"
        case .eefilmUnrated: "eefilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.EgfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "egfilmUnspecified": .egfilmUnspecified
            case "egfilmGn": .egfilmGn
            case "egfilm18": .egfilm18
            case "egfilmBn": .egfilmBn
            case "egfilmUnrated": .egfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .egfilmUnspecified: "egfilmUnspecified"
        case .egfilmGn: "egfilmGn"
        case .egfilm18: "egfilm18"
        case .egfilmBn: "egfilmBn"
        case .egfilmUnrated: "egfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.EirinRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eirinUnspecified": .eirinUnspecified
            case "eirinG": .eirinG
            case "eirinPg12": .eirinPg12
            case "eirinR15plus": .eirinR15plus
            case "eirinR18plus": .eirinR18plus
            case "eirinUnrated": .eirinUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eirinUnspecified: "eirinUnspecified"
        case .eirinG: "eirinG"
        case .eirinPg12: "eirinPg12"
        case .eirinR15plus: "eirinR15plus"
        case .eirinR18plus: "eirinR18plus"
        case .eirinUnrated: "eirinUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FcbmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fcbmUnspecified": .fcbmUnspecified
            case "fcbmU": .fcbmU
            case "fcbmPg13": .fcbmPg13
            case "fcbmP13": .fcbmP13
            case "fcbm18": .fcbm18
            case "fcbm18sx": .fcbm18sx
            case "fcbm18pa": .fcbm18pa
            case "fcbm18sg": .fcbm18sg
            case "fcbm18pl": .fcbm18pl
            case "fcbmUnrated": .fcbmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fcbmUnspecified: "fcbmUnspecified"
        case .fcbmU: "fcbmU"
        case .fcbmPg13: "fcbmPg13"
        case .fcbmP13: "fcbmP13"
        case .fcbm18: "fcbm18"
        case .fcbm18sx: "fcbm18sx"
        case .fcbm18pa: "fcbm18pa"
        case .fcbm18sg: "fcbm18sg"
        case .fcbm18pl: "fcbm18pl"
        case .fcbmUnrated: "fcbmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FcoRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fcoUnspecified": .fcoUnspecified
            case "fcoI": .fcoI
            case "fcoIia": .fcoIia
            case "fcoIib": .fcoIib
            case "fcoIi": .fcoIi
            case "fcoIii": .fcoIii
            case "fcoUnrated": .fcoUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fcoUnspecified: "fcoUnspecified"
        case .fcoI: "fcoI"
        case .fcoIia: "fcoIia"
        case .fcoIib: "fcoIib"
        case .fcoIi: "fcoIi"
        case .fcoIii: "fcoIii"
        case .fcoUnrated: "fcoUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FmocRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fmocUnspecified": .fmocUnspecified
            case "fmocU": .fmocU
            case "fmoc10": .fmoc10
            case "fmoc12": .fmoc12
            case "fmoc16": .fmoc16
            case "fmoc18": .fmoc18
            case "fmocE": .fmocE
            case "fmocUnrated": .fmocUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fmocUnspecified: "fmocUnspecified"
        case .fmocU: "fmocU"
        case .fmoc10: "fmoc10"
        case .fmoc12: "fmoc12"
        case .fmoc16: "fmoc16"
        case .fmoc18: "fmoc18"
        case .fmocE: "fmocE"
        case .fmocUnrated: "fmocUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FpbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fpbUnspecified": .fpbUnspecified
            case "fpbA": .fpbA
            case "fpbPg": .fpbPg
            case "fpb79Pg": .fpb79Pg
            case "fpb1012Pg": .fpb1012Pg
            case "fpb13": .fpb13
            case "fpb16": .fpb16
            case "fpb18": .fpb18
            case "fpbX18": .fpbX18
            case "fpbXx": .fpbXx
            case "fpbUnrated": .fpbUnrated
            case "fpb10": .fpb10
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fpbUnspecified: "fpbUnspecified"
        case .fpbA: "fpbA"
        case .fpbPg: "fpbPg"
        case .fpb79Pg: "fpb79Pg"
        case .fpb1012Pg: "fpb1012Pg"
        case .fpb13: "fpb13"
        case .fpb16: "fpb16"
        case .fpb18: "fpb18"
        case .fpbX18: "fpbX18"
        case .fpbXx: "fpbXx"
        case .fpbUnrated: "fpbUnrated"
        case .fpb10: "fpb10"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FpbRatingReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fpbRatingReasonUnspecified": .fpbRatingReasonUnspecified
            case "fpbBlasphemy": .fpbBlasphemy
            case "fpbLanguage": .fpbLanguage
            case "fpbNudity": .fpbNudity
            case "fpbPrejudice": .fpbPrejudice
            case "fpbSex": .fpbSex
            case "fpbViolence": .fpbViolence
            case "fpbDrugs": .fpbDrugs
            case "fpbSexualViolence": .fpbSexualViolence
            case "fpbHorror": .fpbHorror
            case "fpbCriminalTechniques": .fpbCriminalTechniques
            case "fpbImitativeActsTechniques": .fpbImitativeActsTechniques
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fpbRatingReasonUnspecified: "fpbRatingReasonUnspecified"
        case .fpbBlasphemy: "fpbBlasphemy"
        case .fpbLanguage: "fpbLanguage"
        case .fpbNudity: "fpbNudity"
        case .fpbPrejudice: "fpbPrejudice"
        case .fpbSex: "fpbSex"
        case .fpbViolence: "fpbViolence"
        case .fpbDrugs: "fpbDrugs"
        case .fpbSexualViolence: "fpbSexualViolence"
        case .fpbHorror: "fpbHorror"
        case .fpbCriminalTechniques: "fpbCriminalTechniques"
        case .fpbImitativeActsTechniques: "fpbImitativeActsTechniques"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.FskRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fskUnspecified": .fskUnspecified
            case "fsk0": .fsk0
            case "fsk6": .fsk6
            case "fsk12": .fsk12
            case "fsk16": .fsk16
            case "fsk18": .fsk18
            case "fskUnrated": .fskUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fskUnspecified: "fskUnspecified"
        case .fsk0: "fsk0"
        case .fsk6: "fsk6"
        case .fsk12: "fsk12"
        case .fsk16: "fsk16"
        case .fsk18: "fsk18"
        case .fskUnrated: "fskUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.GrfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grfilmUnspecified": .grfilmUnspecified
            case "grfilmK": .grfilmK
            case "grfilmE": .grfilmE
            case "grfilmK12": .grfilmK12
            case "grfilmK13": .grfilmK13
            case "grfilmK15": .grfilmK15
            case "grfilmK17": .grfilmK17
            case "grfilmK18": .grfilmK18
            case "grfilmUnrated": .grfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grfilmUnspecified: "grfilmUnspecified"
        case .grfilmK: "grfilmK"
        case .grfilmE: "grfilmE"
        case .grfilmK12: "grfilmK12"
        case .grfilmK13: "grfilmK13"
        case .grfilmK15: "grfilmK15"
        case .grfilmK17: "grfilmK17"
        case .grfilmK18: "grfilmK18"
        case .grfilmUnrated: "grfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.IcaaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "icaaUnspecified": .icaaUnspecified
            case "icaaApta": .icaaApta
            case "icaa7": .icaa7
            case "icaa12": .icaa12
            case "icaa13": .icaa13
            case "icaa16": .icaa16
            case "icaa18": .icaa18
            case "icaaX": .icaaX
            case "icaaUnrated": .icaaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .icaaUnspecified: "icaaUnspecified"
        case .icaaApta: "icaaApta"
        case .icaa7: "icaa7"
        case .icaa12: "icaa12"
        case .icaa13: "icaa13"
        case .icaa16: "icaa16"
        case .icaa18: "icaa18"
        case .icaaX: "icaaX"
        case .icaaUnrated: "icaaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.IfcoRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ifcoUnspecified": .ifcoUnspecified
            case "ifcoG": .ifcoG
            case "ifcoPg": .ifcoPg
            case "ifco12": .ifco12
            case "ifco12a": .ifco12a
            case "ifco15": .ifco15
            case "ifco15a": .ifco15a
            case "ifco16": .ifco16
            case "ifco18": .ifco18
            case "ifcoUnrated": .ifcoUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifcoUnspecified: "ifcoUnspecified"
        case .ifcoG: "ifcoG"
        case .ifcoPg: "ifcoPg"
        case .ifco12: "ifco12"
        case .ifco12a: "ifco12a"
        case .ifco15: "ifco15"
        case .ifco15a: "ifco15a"
        case .ifco16: "ifco16"
        case .ifco18: "ifco18"
        case .ifcoUnrated: "ifcoUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.IlfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ilfilmUnspecified": .ilfilmUnspecified
            case "ilfilmAa": .ilfilmAa
            case "ilfilm12": .ilfilm12
            case "ilfilm14": .ilfilm14
            case "ilfilm16": .ilfilm16
            case "ilfilm18": .ilfilm18
            case "ilfilmUnrated": .ilfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ilfilmUnspecified: "ilfilmUnspecified"
        case .ilfilmAa: "ilfilmAa"
        case .ilfilm12: "ilfilm12"
        case .ilfilm14: "ilfilm14"
        case .ilfilm16: "ilfilm16"
        case .ilfilm18: "ilfilm18"
        case .ilfilmUnrated: "ilfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.IncaaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incaaUnspecified": .incaaUnspecified
            case "incaaAtp": .incaaAtp
            case "incaaSam13": .incaaSam13
            case "incaaSam16": .incaaSam16
            case "incaaSam18": .incaaSam18
            case "incaaC": .incaaC
            case "incaaUnrated": .incaaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incaaUnspecified: "incaaUnspecified"
        case .incaaAtp: "incaaAtp"
        case .incaaSam13: "incaaSam13"
        case .incaaSam16: "incaaSam16"
        case .incaaSam18: "incaaSam18"
        case .incaaC: "incaaC"
        case .incaaUnrated: "incaaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.KfcbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kfcbUnspecified": .kfcbUnspecified
            case "kfcbG": .kfcbG
            case "kfcbPg": .kfcbPg
            case "kfcb16plus": .kfcb16plus
            case "kfcbR": .kfcbR
            case "kfcbUnrated": .kfcbUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kfcbUnspecified: "kfcbUnspecified"
        case .kfcbG: "kfcbG"
        case .kfcbPg: "kfcbPg"
        case .kfcb16plus: "kfcb16plus"
        case .kfcbR: "kfcbR"
        case .kfcbUnrated: "kfcbUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.KijkwijzerRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kijkwijzerUnspecified": .kijkwijzerUnspecified
            case "kijkwijzerAl": .kijkwijzerAl
            case "kijkwijzer6": .kijkwijzer6
            case "kijkwijzer9": .kijkwijzer9
            case "kijkwijzer12": .kijkwijzer12
            case "kijkwijzer16": .kijkwijzer16
            case "kijkwijzer18": .kijkwijzer18
            case "kijkwijzerUnrated": .kijkwijzerUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kijkwijzerUnspecified: "kijkwijzerUnspecified"
        case .kijkwijzerAl: "kijkwijzerAl"
        case .kijkwijzer6: "kijkwijzer6"
        case .kijkwijzer9: "kijkwijzer9"
        case .kijkwijzer12: "kijkwijzer12"
        case .kijkwijzer16: "kijkwijzer16"
        case .kijkwijzer18: "kijkwijzer18"
        case .kijkwijzerUnrated: "kijkwijzerUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.KmrbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kmrbUnspecified": .kmrbUnspecified
            case "kmrbAll": .kmrbAll
            case "kmrb12plus": .kmrb12plus
            case "kmrb15plus": .kmrb15plus
            case "kmrbTeenr": .kmrbTeenr
            case "kmrbR": .kmrbR
            case "kmrbUnrated": .kmrbUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kmrbUnspecified: "kmrbUnspecified"
        case .kmrbAll: "kmrbAll"
        case .kmrb12plus: "kmrb12plus"
        case .kmrb15plus: "kmrb15plus"
        case .kmrbTeenr: "kmrbTeenr"
        case .kmrbR: "kmrbR"
        case .kmrbUnrated: "kmrbUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.LsfRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lsfUnspecified": .lsfUnspecified
            case "lsfSu": .lsfSu
            case "lsfA": .lsfA
            case "lsfBo": .lsfBo
            case "lsf13": .lsf13
            case "lsfR": .lsfR
            case "lsf17": .lsf17
            case "lsfD": .lsfD
            case "lsf21": .lsf21
            case "lsfUnrated": .lsfUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lsfUnspecified: "lsfUnspecified"
        case .lsfSu: "lsfSu"
        case .lsfA: "lsfA"
        case .lsfBo: "lsfBo"
        case .lsf13: "lsf13"
        case .lsfR: "lsfR"
        case .lsf17: "lsf17"
        case .lsfD: "lsfD"
        case .lsf21: "lsf21"
        case .lsfUnrated: "lsfUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MccaaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mccaaUnspecified": .mccaaUnspecified
            case "mccaaU": .mccaaU
            case "mccaaPg": .mccaaPg
            case "mccaa12a": .mccaa12a
            case "mccaa12": .mccaa12
            case "mccaa14": .mccaa14
            case "mccaa15": .mccaa15
            case "mccaa16": .mccaa16
            case "mccaa18": .mccaa18
            case "mccaaUnrated": .mccaaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mccaaUnspecified: "mccaaUnspecified"
        case .mccaaU: "mccaaU"
        case .mccaaPg: "mccaaPg"
        case .mccaa12a: "mccaa12a"
        case .mccaa12: "mccaa12"
        case .mccaa14: "mccaa14"
        case .mccaa15: "mccaa15"
        case .mccaa16: "mccaa16"
        case .mccaa18: "mccaa18"
        case .mccaaUnrated: "mccaaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MccypRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mccypUnspecified": .mccypUnspecified
            case "mccypA": .mccypA
            case "mccyp7": .mccyp7
            case "mccyp11": .mccyp11
            case "mccyp15": .mccyp15
            case "mccypUnrated": .mccypUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mccypUnspecified: "mccypUnspecified"
        case .mccypA: "mccypA"
        case .mccyp7: "mccyp7"
        case .mccyp11: "mccyp11"
        case .mccyp15: "mccyp15"
        case .mccypUnrated: "mccypUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.McstRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mcstUnspecified": .mcstUnspecified
            case "mcstP": .mcstP
            case "mcst0": .mcst0
            case "mcstC13": .mcstC13
            case "mcstC16": .mcstC16
            case "mcst16plus": .mcst16plus
            case "mcstC18": .mcstC18
            case "mcstGPg": .mcstGpg
            case "mcstUnrated": .mcstUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mcstUnspecified: "mcstUnspecified"
        case .mcstP: "mcstP"
        case .mcst0: "mcst0"
        case .mcstC13: "mcstC13"
        case .mcstC16: "mcstC16"
        case .mcst16plus: "mcst16plus"
        case .mcstC18: "mcstC18"
        case .mcstGpg: "mcstGPg"
        case .mcstUnrated: "mcstUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MdaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mdaUnspecified": .mdaUnspecified
            case "mdaG": .mdaG
            case "mdaPg": .mdaPg
            case "mdaPg13": .mdaPg13
            case "mdaNc16": .mdaNc16
            case "mdaM18": .mdaM18
            case "mdaR21": .mdaR21
            case "mdaUnrated": .mdaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mdaUnspecified: "mdaUnspecified"
        case .mdaG: "mdaG"
        case .mdaPg: "mdaPg"
        case .mdaPg13: "mdaPg13"
        case .mdaNc16: "mdaNc16"
        case .mdaM18: "mdaM18"
        case .mdaR21: "mdaR21"
        case .mdaUnrated: "mdaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MedietilsynetRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "medietilsynetUnspecified": .medietilsynetUnspecified
            case "medietilsynetA": .medietilsynetA
            case "medietilsynet6": .medietilsynet6
            case "medietilsynet7": .medietilsynet7
            case "medietilsynet9": .medietilsynet9
            case "medietilsynet11": .medietilsynet11
            case "medietilsynet12": .medietilsynet12
            case "medietilsynet15": .medietilsynet15
            case "medietilsynet18": .medietilsynet18
            case "medietilsynetUnrated": .medietilsynetUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .medietilsynetUnspecified: "medietilsynetUnspecified"
        case .medietilsynetA: "medietilsynetA"
        case .medietilsynet6: "medietilsynet6"
        case .medietilsynet7: "medietilsynet7"
        case .medietilsynet9: "medietilsynet9"
        case .medietilsynet11: "medietilsynet11"
        case .medietilsynet12: "medietilsynet12"
        case .medietilsynet15: "medietilsynet15"
        case .medietilsynet18: "medietilsynet18"
        case .medietilsynetUnrated: "medietilsynetUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MekuRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mekuUnspecified": .mekuUnspecified
            case "mekuS": .mekuS
            case "meku7": .meku7
            case "meku12": .meku12
            case "meku16": .meku16
            case "meku18": .meku18
            case "mekuUnrated": .mekuUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mekuUnspecified: "mekuUnspecified"
        case .mekuS: "mekuS"
        case .meku7: "meku7"
        case .meku12: "meku12"
        case .meku16: "meku16"
        case .meku18: "meku18"
        case .mekuUnrated: "mekuUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MenaMpaaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "menaMpaaUnspecified": .menaMpaaUnspecified
            case "menaMpaaG": .menaMpaaG
            case "menaMpaaPg": .menaMpaaPg
            case "menaMpaaPg13": .menaMpaaPg13
            case "menaMpaaR": .menaMpaaR
            case "menaMpaaUnrated": .menaMpaaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .menaMpaaUnspecified: "menaMpaaUnspecified"
        case .menaMpaaG: "menaMpaaG"
        case .menaMpaaPg: "menaMpaaPg"
        case .menaMpaaPg13: "menaMpaaPg13"
        case .menaMpaaR: "menaMpaaR"
        case .menaMpaaUnrated: "menaMpaaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MibacRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mibacUnspecified": .mibacUnspecified
            case "mibacT": .mibacT
            case "mibacVap": .mibacVap
            case "mibacVm6": .mibacVm6
            case "mibacVm12": .mibacVm12
            case "mibacVm14": .mibacVm14
            case "mibacVm16": .mibacVm16
            case "mibacVm18": .mibacVm18
            case "mibacUnrated": .mibacUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mibacUnspecified: "mibacUnspecified"
        case .mibacT: "mibacT"
        case .mibacVap: "mibacVap"
        case .mibacVm6: "mibacVm6"
        case .mibacVm12: "mibacVm12"
        case .mibacVm14: "mibacVm14"
        case .mibacVm16: "mibacVm16"
        case .mibacVm18: "mibacVm18"
        case .mibacUnrated: "mibacUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MocRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mocUnspecified": .mocUnspecified
            case "mocE": .mocE
            case "mocT": .mocT
            case "moc7": .moc7
            case "moc12": .moc12
            case "moc15": .moc15
            case "moc18": .moc18
            case "mocX": .mocX
            case "mocBanned": .mocBanned
            case "mocUnrated": .mocUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mocUnspecified: "mocUnspecified"
        case .mocE: "mocE"
        case .mocT: "mocT"
        case .moc7: "moc7"
        case .moc12: "moc12"
        case .moc15: "moc15"
        case .moc18: "moc18"
        case .mocX: "mocX"
        case .mocBanned: "mocBanned"
        case .mocUnrated: "mocUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MoctwRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "moctwUnspecified": .moctwUnspecified
            case "moctwG": .moctwG
            case "moctwP": .moctwP
            case "moctwPg": .moctwPg
            case "moctwR": .moctwR
            case "moctwUnrated": .moctwUnrated
            case "moctwR12": .moctwR12
            case "moctwR15": .moctwR15
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .moctwUnspecified: "moctwUnspecified"
        case .moctwG: "moctwG"
        case .moctwP: "moctwP"
        case .moctwPg: "moctwPg"
        case .moctwR: "moctwR"
        case .moctwUnrated: "moctwUnrated"
        case .moctwR12: "moctwR12"
        case .moctwR15: "moctwR15"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MpaaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mpaaUnspecified": .mpaaUnspecified
            case "mpaaG": .mpaaG
            case "mpaaPg": .mpaaPg
            case "mpaaPg13": .mpaaPg13
            case "mpaaR": .mpaaR
            case "mpaaNc17": .mpaaNc17
            case "mpaaX": .mpaaX
            case "mpaaUnrated": .mpaaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mpaaUnspecified: "mpaaUnspecified"
        case .mpaaG: "mpaaG"
        case .mpaaPg: "mpaaPg"
        case .mpaaPg13: "mpaaPg13"
        case .mpaaR: "mpaaR"
        case .mpaaNc17: "mpaaNc17"
        case .mpaaX: "mpaaX"
        case .mpaaUnrated: "mpaaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MpaatRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mpaatUnspecified": .mpaatUnspecified
            case "mpaatGb": .mpaatGb
            case "mpaatRb": .mpaatRb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mpaatUnspecified: "mpaatUnspecified"
        case .mpaatGb: "mpaatGb"
        case .mpaatRb: "mpaatRb"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.MtrcbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mtrcbUnspecified": .mtrcbUnspecified
            case "mtrcbG": .mtrcbG
            case "mtrcbPg": .mtrcbPg
            case "mtrcbR13": .mtrcbR13
            case "mtrcbR16": .mtrcbR16
            case "mtrcbR18": .mtrcbR18
            case "mtrcbX": .mtrcbX
            case "mtrcbUnrated": .mtrcbUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mtrcbUnspecified: "mtrcbUnspecified"
        case .mtrcbG: "mtrcbG"
        case .mtrcbPg: "mtrcbPg"
        case .mtrcbR13: "mtrcbR13"
        case .mtrcbR16: "mtrcbR16"
        case .mtrcbR18: "mtrcbR18"
        case .mtrcbX: "mtrcbX"
        case .mtrcbUnrated: "mtrcbUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NbcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nbcUnspecified": .nbcUnspecified
            case "nbcG": .nbcG
            case "nbcPg": .nbcPg
            case "nbc12plus": .nbc12plus
            case "nbc15plus": .nbc15plus
            case "nbc18plus": .nbc18plus
            case "nbc18plusr": .nbc18plusr
            case "nbcPu": .nbcPu
            case "nbcUnrated": .nbcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nbcUnspecified: "nbcUnspecified"
        case .nbcG: "nbcG"
        case .nbcPg: "nbcPg"
        case .nbc12plus: "nbc12plus"
        case .nbc15plus: "nbc15plus"
        case .nbc18plus: "nbc18plus"
        case .nbc18plusr: "nbc18plusr"
        case .nbcPu: "nbcPu"
        case .nbcUnrated: "nbcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NbcplRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nbcplUnspecified": .nbcplUnspecified
            case "nbcplI": .nbcplI
            case "nbcplIi": .nbcplIi
            case "nbcplIii": .nbcplIii
            case "nbcplIv": .nbcplIv
            case "nbcpl18plus": .nbcpl18plus
            case "nbcplUnrated": .nbcplUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nbcplUnspecified: "nbcplUnspecified"
        case .nbcplI: "nbcplI"
        case .nbcplIi: "nbcplIi"
        case .nbcplIii: "nbcplIii"
        case .nbcplIv: "nbcplIv"
        case .nbcpl18plus: "nbcpl18plus"
        case .nbcplUnrated: "nbcplUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NfrcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nfrcUnspecified": .nfrcUnspecified
            case "nfrcA": .nfrcA
            case "nfrcB": .nfrcB
            case "nfrcC": .nfrcC
            case "nfrcD": .nfrcD
            case "nfrcX": .nfrcX
            case "nfrcUnrated": .nfrcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nfrcUnspecified: "nfrcUnspecified"
        case .nfrcA: "nfrcA"
        case .nfrcB: "nfrcB"
        case .nfrcC: "nfrcC"
        case .nfrcD: "nfrcD"
        case .nfrcX: "nfrcX"
        case .nfrcUnrated: "nfrcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NfvcbRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nfvcbUnspecified": .nfvcbUnspecified
            case "nfvcbG": .nfvcbG
            case "nfvcbPg": .nfvcbPg
            case "nfvcb12": .nfvcb12
            case "nfvcb12a": .nfvcb12a
            case "nfvcb15": .nfvcb15
            case "nfvcb18": .nfvcb18
            case "nfvcbRe": .nfvcbRe
            case "nfvcbUnrated": .nfvcbUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nfvcbUnspecified: "nfvcbUnspecified"
        case .nfvcbG: "nfvcbG"
        case .nfvcbPg: "nfvcbPg"
        case .nfvcb12: "nfvcb12"
        case .nfvcb12a: "nfvcb12a"
        case .nfvcb15: "nfvcb15"
        case .nfvcb18: "nfvcb18"
        case .nfvcbRe: "nfvcbRe"
        case .nfvcbUnrated: "nfvcbUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NkclvRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nkclvUnspecified": .nkclvUnspecified
            case "nkclvU": .nkclvU
            case "nkclv7plus": .nkclv7plus
            case "nkclv12plus": .nkclv12plus
            case "nkclv16plus": .nkclv16plus
            case "nkclv18plus": .nkclv18plus
            case "nkclvUnrated": .nkclvUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nkclvUnspecified: "nkclvUnspecified"
        case .nkclvU: "nkclvU"
        case .nkclv7plus: "nkclv7plus"
        case .nkclv12plus: "nkclv12plus"
        case .nkclv16plus: "nkclv16plus"
        case .nkclv18plus: "nkclv18plus"
        case .nkclvUnrated: "nkclvUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.NmcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nmcUnspecified": .nmcUnspecified
            case "nmcG": .nmcG
            case "nmcPg": .nmcPg
            case "nmcPg13": .nmcPg13
            case "nmcPg15": .nmcPg15
            case "nmc15plus": .nmc15plus
            case "nmc18plus": .nmc18plus
            case "nmc18tc": .nmc18tc
            case "nmcUnrated": .nmcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nmcUnspecified: "nmcUnspecified"
        case .nmcG: "nmcG"
        case .nmcPg: "nmcPg"
        case .nmcPg13: "nmcPg13"
        case .nmcPg15: "nmcPg15"
        case .nmc15plus: "nmc15plus"
        case .nmc18plus: "nmc18plus"
        case .nmc18tc: "nmc18tc"
        case .nmcUnrated: "nmcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.OflcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oflcUnspecified": .oflcUnspecified
            case "oflcG": .oflcG
            case "oflcPg": .oflcPg
            case "oflcM": .oflcM
            case "oflcR13": .oflcR13
            case "oflcR15": .oflcR15
            case "oflcR16": .oflcR16
            case "oflcR18": .oflcR18
            case "oflcUnrated": .oflcUnrated
            case "oflcRp13": .oflcRp13
            case "oflcRp16": .oflcRp16
            case "oflcRp18": .oflcRp18
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oflcUnspecified: "oflcUnspecified"
        case .oflcG: "oflcG"
        case .oflcPg: "oflcPg"
        case .oflcM: "oflcM"
        case .oflcR13: "oflcR13"
        case .oflcR15: "oflcR15"
        case .oflcR16: "oflcR16"
        case .oflcR18: "oflcR18"
        case .oflcUnrated: "oflcUnrated"
        case .oflcRp13: "oflcRp13"
        case .oflcRp16: "oflcRp16"
        case .oflcRp18: "oflcRp18"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.PefilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pefilmUnspecified": .pefilmUnspecified
            case "pefilmPt": .pefilmPt
            case "pefilmPg": .pefilmPg
            case "pefilm14": .pefilm14
            case "pefilm18": .pefilm18
            case "pefilmUnrated": .pefilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pefilmUnspecified: "pefilmUnspecified"
        case .pefilmPt: "pefilmPt"
        case .pefilmPg: "pefilmPg"
        case .pefilm14: "pefilm14"
        case .pefilm18: "pefilm18"
        case .pefilmUnrated: "pefilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.RcnofRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rcnofUnspecified": .rcnofUnspecified
            case "rcnofI": .rcnofI
            case "rcnofIi": .rcnofIi
            case "rcnofIii": .rcnofIii
            case "rcnofIv": .rcnofIv
            case "rcnofV": .rcnofV
            case "rcnofVi": .rcnofVi
            case "rcnofUnrated": .rcnofUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rcnofUnspecified: "rcnofUnspecified"
        case .rcnofI: "rcnofI"
        case .rcnofIi: "rcnofIi"
        case .rcnofIii: "rcnofIii"
        case .rcnofIv: "rcnofIv"
        case .rcnofV: "rcnofV"
        case .rcnofVi: "rcnofVi"
        case .rcnofUnrated: "rcnofUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.ResorteviolenciaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "resorteviolenciaUnspecified": .resorteviolenciaUnspecified
            case "resorteviolenciaA": .resorteviolenciaA
            case "resorteviolenciaB": .resorteviolenciaB
            case "resorteviolenciaC": .resorteviolenciaC
            case "resorteviolenciaD": .resorteviolenciaD
            case "resorteviolenciaE": .resorteviolenciaE
            case "resorteviolenciaUnrated": .resorteviolenciaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resorteviolenciaUnspecified: "resorteviolenciaUnspecified"
        case .resorteviolenciaA: "resorteviolenciaA"
        case .resorteviolenciaB: "resorteviolenciaB"
        case .resorteviolenciaC: "resorteviolenciaC"
        case .resorteviolenciaD: "resorteviolenciaD"
        case .resorteviolenciaE: "resorteviolenciaE"
        case .resorteviolenciaUnrated: "resorteviolenciaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.RtcRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rtcUnspecified": .rtcUnspecified
            case "rtcAa": .rtcAa
            case "rtcA": .rtcA
            case "rtcB": .rtcB
            case "rtcB15": .rtcB15
            case "rtcC": .rtcC
            case "rtcD": .rtcD
            case "rtcUnrated": .rtcUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rtcUnspecified: "rtcUnspecified"
        case .rtcAa: "rtcAa"
        case .rtcA: "rtcA"
        case .rtcB: "rtcB"
        case .rtcB15: "rtcB15"
        case .rtcC: "rtcC"
        case .rtcD: "rtcD"
        case .rtcUnrated: "rtcUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.RteRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rteUnspecified": .rteUnspecified
            case "rteGa": .rteGa
            case "rteCh": .rteCh
            case "rtePs": .rtePs
            case "rteMa": .rteMa
            case "rteUnrated": .rteUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rteUnspecified: "rteUnspecified"
        case .rteGa: "rteGa"
        case .rteCh: "rteCh"
        case .rtePs: "rtePs"
        case .rteMa: "rteMa"
        case .rteUnrated: "rteUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.RussiaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "russiaUnspecified": .russiaUnspecified
            case "russia0": .russia0
            case "russia6": .russia6
            case "russia12": .russia12
            case "russia16": .russia16
            case "russia18": .russia18
            case "russiaUnrated": .russiaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .russiaUnspecified: "russiaUnspecified"
        case .russia0: "russia0"
        case .russia6: "russia6"
        case .russia12: "russia12"
        case .russia16: "russia16"
        case .russia18: "russia18"
        case .russiaUnrated: "russiaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.SkfilmRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skfilmUnspecified": .skfilmUnspecified
            case "skfilmG": .skfilmG
            case "skfilmP2": .skfilmP2
            case "skfilmP5": .skfilmP5
            case "skfilmP8": .skfilmP8
            case "skfilmUnrated": .skfilmUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skfilmUnspecified: "skfilmUnspecified"
        case .skfilmG: "skfilmG"
        case .skfilmP2: "skfilmP2"
        case .skfilmP5: "skfilmP5"
        case .skfilmP8: "skfilmP8"
        case .skfilmUnrated: "skfilmUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.SmaisRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "smaisUnspecified": .smaisUnspecified
            case "smaisL": .smaisL
            case "smais7": .smais7
            case "smais12": .smais12
            case "smais14": .smais14
            case "smais16": .smais16
            case "smais18": .smais18
            case "smaisUnrated": .smaisUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smaisUnspecified: "smaisUnspecified"
        case .smaisL: "smaisL"
        case .smais7: "smais7"
        case .smais12: "smais12"
        case .smais14: "smais14"
        case .smais16: "smais16"
        case .smais18: "smais18"
        case .smaisUnrated: "smaisUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.SmsaRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "smsaUnspecified": .smsaUnspecified
            case "smsaA": .smsaA
            case "smsa7": .smsa7
            case "smsa11": .smsa11
            case "smsa15": .smsa15
            case "smsaUnrated": .smsaUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smsaUnspecified: "smsaUnspecified"
        case .smsaA: "smsaA"
        case .smsa7: "smsa7"
        case .smsa11: "smsa11"
        case .smsa15: "smsa15"
        case .smsaUnrated: "smsaUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.TvpgRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tvpgUnspecified": .tvpgUnspecified
            case "tvpgY": .tvpgY
            case "tvpgY7": .tvpgY7
            case "tvpgY7Fv": .tvpgY7Fv
            case "tvpgG": .tvpgG
            case "tvpgPg": .tvpgPg
            case "pg14": .pg14
            case "tvpgMa": .tvpgMa
            case "tvpgUnrated": .tvpgUnrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tvpgUnspecified: "tvpgUnspecified"
        case .tvpgY: "tvpgY"
        case .tvpgY7: "tvpgY7"
        case .tvpgY7Fv: "tvpgY7Fv"
        case .tvpgG: "tvpgG"
        case .tvpgPg: "tvpgPg"
        case .pg14: "pg14"
        case .tvpgMa: "tvpgMa"
        case .tvpgUnrated: "tvpgUnrated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating.YtRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ytUnspecified": .ytUnspecified
            case "ytAgeRestricted": .ytAgeRestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ytUnspecified: "ytUnspecified"
        case .ytAgeRestricted: "ytAgeRestricted"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ContentRating {
    public enum AcbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acbUnspecified
        case acbE
        case acbP
        case acbC
        case acbG
        case acbPg
        case acbM
        case acbMa15plus
        case acbR18plus
        case acbUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum AgcomRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agcomUnspecified
        case agcomT
        case agcomVm14
        case agcomVm18
        case agcomUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum AnatelRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anatelUnspecified
        case anatelF
        case anatelI
        case anatelI7
        case anatelI10
        case anatelI12
        case anatelR
        case anatelA
        case anatelUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum BbfcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bbfcUnspecified
        case bbfcU
        case bbfcPg
        case bbfc12a
        case bbfc12
        case bbfc15
        case bbfc18
        case bbfcR18
        case bbfcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum BfvcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bfvcUnspecified
        case bfvcG
        case bfvcE
        case bfvc13
        case bfvc15
        case bfvc18
        case bfvc20
        case bfvcB
        case bfvcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum BmukkRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bmukkUnspecified
        case bmukkAa
        case bmukk6
        case bmukk8
        case bmukk10
        case bmukk12
        case bmukk14
        case bmukk16
        case bmukkUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CatvRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catvUnspecified
        case catvC
        case catvC8
        case catvG
        case catvPg
        case catv14plus
        case catv18plus
        case catvUnrated
        case catvE
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CatvfrRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catvfrUnspecified
        case catvfrG
        case catvfr8plus
        case catvfr13plus
        case catvfr16plus
        case catvfr18plus
        case catvfrUnrated
        case catvfrE
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CbfcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cbfcUnspecified
        case cbfcU
        case cbfcUa
        case cbfcUa7plus
        case cbfcUa13plus
        case cbfcUa16plus
        case cbfcA
        case cbfcS
        case cbfcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CccRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cccUnspecified
        case cccTe
        case ccc6
        case ccc14
        case ccc18
        case ccc18v
        case ccc18s
        case cccUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CceRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cceUnspecified
        case cceM4
        case cceM6
        case cceM12
        case cceM16
        case cceM18
        case cceUnrated
        case cceM14
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum ChfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chfilmUnspecified
        case chfilm0
        case chfilm6
        case chfilm12
        case chfilm16
        case chfilm18
        case chfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum ChvrsRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chvrsUnspecified
        case chvrsG
        case chvrsPg
        case chvrs14a
        case chvrs18a
        case chvrsR
        case chvrsE
        case chvrsUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CicfRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cicfUnspecified
        case cicfE
        case cicfKtEa
        case cicfKntEna
        case cicfUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CnaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cnaUnspecified
        case cnaAp
        case cna12
        case cna15
        case cna18
        case cna18plus
        case cnaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CncRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cncUnspecified
        case cncT
        case cnc10
        case cnc12
        case cnc16
        case cnc18
        case cncE
        case cncInterdiction
        case cncUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CsaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csaUnspecified
        case csaT
        case csa10
        case csa12
        case csa16
        case csa18
        case csaInterdiction
        case csaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CscfRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cscfUnspecified
        case cscfAl
        case cscfA
        case cscf6
        case cscf9
        case cscf12
        case cscf16
        case cscf18
        case cscfUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum CzfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case czfilmUnspecified
        case czfilmU
        case czfilm12
        case czfilm14
        case czfilm18
        case czfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum DjctqRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case djctqUnspecified
        case djctqL
        case djctq10
        case djctq12
        case djctq14
        case djctq16
        case djctq18
        case djctqEr
        case djctqL10
        case djctqL12
        case djctqL14
        case djctqL16
        case djctqL18
        case djctq1012
        case djctq1014
        case djctq1016
        case djctq1018
        case djctq1214
        case djctq1216
        case djctq1218
        case djctq1416
        case djctq1418
        case djctq1618
        case djctqUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum DjctqRatingReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case djctqRatingReasonUnspecified
        case djctqViolence
        case djctqExtremeViolence
        case djctqSexualContent
        case djctqNudity
        case djctqSex
        case djctqExplicitSex
        case djctqDrugs
        case djctqLegalDrugs
        case djctqIllegalDrugs
        case djctqInappropriateLanguage
        case djctqCriminalActs
        case djctqImpactingContent
        case djctqFear
        case djctqMedicalProcedures
        case djctqSensitiveTopics
        case djctqFantasyViolence
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum EcbmctRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecbmctUnspecified
        case ecbmctG
        case ecbmct7a
        case ecbmct7plus
        case ecbmct13a
        case ecbmct13plus
        case ecbmct15a
        case ecbmct15plus
        case ecbmct18plus
        case ecbmctUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum EefilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eefilmUnspecified
        case eefilmPere
        case eefilmL
        case eefilmMs6
        case eefilmK6
        case eefilmMs12
        case eefilmK12
        case eefilmK14
        case eefilmK16
        case eefilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum EgfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case egfilmUnspecified
        case egfilmGn
        case egfilm18
        case egfilmBn
        case egfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum EirinRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eirinUnspecified
        case eirinG
        case eirinPg12
        case eirinR15plus
        case eirinR18plus
        case eirinUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FcbmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fcbmUnspecified
        case fcbmU
        case fcbmPg13
        case fcbmP13
        case fcbm18
        case fcbm18sx
        case fcbm18pa
        case fcbm18sg
        case fcbm18pl
        case fcbmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FcoRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fcoUnspecified
        case fcoI
        case fcoIia
        case fcoIib
        case fcoIi
        case fcoIii
        case fcoUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FmocRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fmocUnspecified
        case fmocU
        case fmoc10
        case fmoc12
        case fmoc16
        case fmoc18
        case fmocE
        case fmocUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FpbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fpbUnspecified
        case fpbA
        case fpbPg
        case fpb79Pg
        case fpb1012Pg
        case fpb13
        case fpb16
        case fpb18
        case fpbX18
        case fpbXx
        case fpbUnrated
        case fpb10
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FpbRatingReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fpbRatingReasonUnspecified
        case fpbBlasphemy
        case fpbLanguage
        case fpbNudity
        case fpbPrejudice
        case fpbSex
        case fpbViolence
        case fpbDrugs
        case fpbSexualViolence
        case fpbHorror
        case fpbCriminalTechniques
        case fpbImitativeActsTechniques
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum FskRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fskUnspecified
        case fsk0
        case fsk6
        case fsk12
        case fsk16
        case fsk18
        case fskUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum GrfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grfilmUnspecified
        case grfilmK
        case grfilmE
        case grfilmK12
        case grfilmK13
        case grfilmK15
        case grfilmK17
        case grfilmK18
        case grfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum IcaaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case icaaUnspecified
        case icaaApta
        case icaa7
        case icaa12
        case icaa13
        case icaa16
        case icaa18
        case icaaX
        case icaaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum IfcoRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifcoUnspecified
        case ifcoG
        case ifcoPg
        case ifco12
        case ifco12a
        case ifco15
        case ifco15a
        case ifco16
        case ifco18
        case ifcoUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum IlfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ilfilmUnspecified
        case ilfilmAa
        case ilfilm12
        case ilfilm14
        case ilfilm16
        case ilfilm18
        case ilfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum IncaaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incaaUnspecified
        case incaaAtp
        case incaaSam13
        case incaaSam16
        case incaaSam18
        case incaaC
        case incaaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum KfcbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kfcbUnspecified
        case kfcbG
        case kfcbPg
        case kfcb16plus
        case kfcbR
        case kfcbUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum KijkwijzerRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kijkwijzerUnspecified
        case kijkwijzerAl
        case kijkwijzer6
        case kijkwijzer9
        case kijkwijzer12
        case kijkwijzer16
        case kijkwijzer18
        case kijkwijzerUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum KmrbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kmrbUnspecified
        case kmrbAll
        case kmrb12plus
        case kmrb15plus
        case kmrbTeenr
        case kmrbR
        case kmrbUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum LsfRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lsfUnspecified
        case lsfSu
        case lsfA
        case lsfBo
        case lsf13
        case lsfR
        case lsf17
        case lsfD
        case lsf21
        case lsfUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MccaaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mccaaUnspecified
        case mccaaU
        case mccaaPg
        case mccaa12a
        case mccaa12
        case mccaa14
        case mccaa15
        case mccaa16
        case mccaa18
        case mccaaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MccypRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mccypUnspecified
        case mccypA
        case mccyp7
        case mccyp11
        case mccyp15
        case mccypUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum McstRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcstUnspecified
        case mcstP
        case mcst0
        case mcstC13
        case mcstC16
        case mcst16plus
        case mcstC18
        case mcstGpg
        case mcstUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MdaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mdaUnspecified
        case mdaG
        case mdaPg
        case mdaPg13
        case mdaNc16
        case mdaM18
        case mdaR21
        case mdaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MedietilsynetRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case medietilsynetUnspecified
        case medietilsynetA
        case medietilsynet6
        case medietilsynet7
        case medietilsynet9
        case medietilsynet11
        case medietilsynet12
        case medietilsynet15
        case medietilsynet18
        case medietilsynetUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MekuRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mekuUnspecified
        case mekuS
        case meku7
        case meku12
        case meku16
        case meku18
        case mekuUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MenaMpaaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case menaMpaaUnspecified
        case menaMpaaG
        case menaMpaaPg
        case menaMpaaPg13
        case menaMpaaR
        case menaMpaaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MibacRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mibacUnspecified
        case mibacT
        case mibacVap
        case mibacVm6
        case mibacVm12
        case mibacVm14
        case mibacVm16
        case mibacVm18
        case mibacUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MocRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mocUnspecified
        case mocE
        case mocT
        case moc7
        case moc12
        case moc15
        case moc18
        case mocX
        case mocBanned
        case mocUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MoctwRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case moctwUnspecified
        case moctwG
        case moctwP
        case moctwPg
        case moctwR
        case moctwUnrated
        case moctwR12
        case moctwR15
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MpaaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mpaaUnspecified
        case mpaaG
        case mpaaPg
        case mpaaPg13
        case mpaaR
        case mpaaNc17
        case mpaaX
        case mpaaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MpaatRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mpaatUnspecified
        case mpaatGb
        case mpaatRb
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum MtrcbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mtrcbUnspecified
        case mtrcbG
        case mtrcbPg
        case mtrcbR13
        case mtrcbR16
        case mtrcbR18
        case mtrcbX
        case mtrcbUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NbcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nbcUnspecified
        case nbcG
        case nbcPg
        case nbc12plus
        case nbc15plus
        case nbc18plus
        case nbc18plusr
        case nbcPu
        case nbcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NbcplRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nbcplUnspecified
        case nbcplI
        case nbcplIi
        case nbcplIii
        case nbcplIv
        case nbcpl18plus
        case nbcplUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NfrcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nfrcUnspecified
        case nfrcA
        case nfrcB
        case nfrcC
        case nfrcD
        case nfrcX
        case nfrcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NfvcbRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nfvcbUnspecified
        case nfvcbG
        case nfvcbPg
        case nfvcb12
        case nfvcb12a
        case nfvcb15
        case nfvcb18
        case nfvcbRe
        case nfvcbUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NkclvRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nkclvUnspecified
        case nkclvU
        case nkclv7plus
        case nkclv12plus
        case nkclv16plus
        case nkclv18plus
        case nkclvUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum NmcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nmcUnspecified
        case nmcG
        case nmcPg
        case nmcPg13
        case nmcPg15
        case nmc15plus
        case nmc18plus
        case nmc18tc
        case nmcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum OflcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oflcUnspecified
        case oflcG
        case oflcPg
        case oflcM
        case oflcR13
        case oflcR15
        case oflcR16
        case oflcR18
        case oflcUnrated
        case oflcRp13
        case oflcRp16
        case oflcRp18
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum PefilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pefilmUnspecified
        case pefilmPt
        case pefilmPg
        case pefilm14
        case pefilm18
        case pefilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum RcnofRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rcnofUnspecified
        case rcnofI
        case rcnofIi
        case rcnofIii
        case rcnofIv
        case rcnofV
        case rcnofVi
        case rcnofUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum ResorteviolenciaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resorteviolenciaUnspecified
        case resorteviolenciaA
        case resorteviolenciaB
        case resorteviolenciaC
        case resorteviolenciaD
        case resorteviolenciaE
        case resorteviolenciaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum RtcRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rtcUnspecified
        case rtcAa
        case rtcA
        case rtcB
        case rtcB15
        case rtcC
        case rtcD
        case rtcUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum RteRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rteUnspecified
        case rteGa
        case rteCh
        case rtePs
        case rteMa
        case rteUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum RussiaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case russiaUnspecified
        case russia0
        case russia6
        case russia12
        case russia16
        case russia18
        case russiaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum SkfilmRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skfilmUnspecified
        case skfilmG
        case skfilmP2
        case skfilmP5
        case skfilmP8
        case skfilmUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum SmaisRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smaisUnspecified
        case smaisL
        case smais7
        case smais12
        case smais14
        case smais16
        case smais18
        case smaisUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum SmsaRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smsaUnspecified
        case smsaA
        case smsa7
        case smsa11
        case smsa15
        case smsaUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum TvpgRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tvpgUnspecified
        case tvpgY
        case tvpgY7
        case tvpgY7Fv
        case tvpgG
        case tvpgPg
        case pg14
        case tvpgMa
        case tvpgUnrated
        case other(String)
    }
}

extension Google.YouTube.ContentRating {
    public enum YtRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ytUnspecified
        case ytAgeRestricted
        case other(String)
    }
}
