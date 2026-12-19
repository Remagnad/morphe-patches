.class public final Lhk/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static d:Lhk/b;


# instance fields
.field public final a:Landroid/util/SparseArray;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lhk/b;->a:Landroid/util/SparseArray;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lhk/b;->b:Ljava/util/HashMap;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lhk/b;->c:Ljava/util/ArrayList;

    new-instance p0, Landroid/content/pm/Signature;

    const-string v3, "308204d4308203bca003020102020900d20995a79c0daad6300d06092a864886f70d01010505003081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d301e170d3131303632323132323531325a170d3338313130373132323531325a3081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d30820120300d06092a864886f70d01010105000382010d00308201080282010100c986384a3e1f2fb206670e78ef232215c0d26f45a22728db99a44da11c35ac33a71fe071c4a2d6825a9b4c88b333ed96f3c5e6c666d60f3ee94c490885abcf8dc660f707aabc77ead3e2d0d8aee8108c15cd260f2e85042c28d2f292daa3c6da0c7bf2391db7841aade8fdf0c9d0defcf77124e6d2de0a9e0d2da746c3670e4ffcdc85b701bb4744861b96ff7311da3603c5a10336e55ffa34b4353eedc85f51015e1518c67e309e39f87639ff178107f109cd18411a6077f26964b6e63f8a70b9619db04306a323c1a1d23af867e19f14f570ffe573d0e3a0c2b30632aaec3173380994be1e341e3a90bd2e4b615481f46db39ea83816448ec35feb1735c1f3020103a382010b30820107301d0603551d0e04160414932c3af70b627a0c7610b5a0e7427d6cfaea3f1e3081d70603551d230481cf3081cc8014932c3af70b627a0c7610b5a0e7427d6cfaea3f1ea181a8a481a53081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d820900d20995a79c0daad6300c0603551d13040530030101ff300d06092a864886f70d01010505000382010100329601fe40e036a4a86cc5d49dd8c1b5415998e72637538b0d430369ac51530f63aace8c019a1a66616a2f1bb2c5fabd6f313261f380e3471623f053d9e3c53f5fd6d1965d7b000e4dc244c1b27e2fe9a323ff077f52c4675e86247aa801187137e30c9bbf01c567a4299db4bf0b25b7d7107a7b81ee102f72ff47950164e26752e114c42f8b9d2a42e7308897ec640ea1924ed13abbe9d120912b62f4926493a86db94c0b46f44c6161d58c2f648164890c512dfb28d42c855bf470dbee2dab6960cad04e81f71525ded46cdd0f359f99c460db9f007d96ce83b4b218ac2d82c48f12608d469733f05a3375594669ccbf8a495544d6c5701e9369c08c810158"

    invoke-direct {p0, v3}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p0, Landroid/content/pm/Signature;

    const-string v3, "308204d4308203bca003020102020900f3a752a8cbb7ac6a300d06092a864886f70d01010505003081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d301e170d3131303732373132323632335a170d3338313231323132323632335a3081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d30820120300d06092a864886f70d01010105000382010d00308201080282010100bd20d27f5127981cf0855e43e64d8018b92401ff0b4b241eeb54c4fb0e84dcf94cf8da888e34c1c370bc437f77880819f3a9894019f05d5514bc3d20d17e968167d85990fa1a44b9e79aa1da9681dc8d2c39b98b3b257918748c6f5bb9126330d72fdc26065e717f1a5c27c8b075f1a8d7325f7eb2d57ee34d93d76a5c529d2e0789392793c68c8f5090c4d2d093190b3279943550e2f5c864118e84d6c6c6bc67815148db8752e4bf69a9ca729ca4704d966e8dd591506dfc9dd9c8c33bdc7bf58660df6be3b45753983a092c3a4ae899d1f2253017ba606a5b1dda2f5511fcf530ea43c7dc05ff1621d305f12a37148e72078aaf644dadc98f3b6789cb6655020103a382010b30820107301d0603551d0e041604142fa3167aab7de1f13b4edef062fa715c0609f0bf3081d70603551d230481cf3081cc80142fa3167aab7de1f13b4edef062fa715c0609f0bfa181a8a481a53081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d820900f3a752a8cbb7ac6a300c0603551d13040530030101ff300d06092a864886f70d01010505000382010100498ed96cbc503fb1b72402dcb8ba364d8aa11dc5b9a7e191d200af4051272519b3099eba16e538044f086a1e36710abf2980efb437b6a9bebfab93417c068ea18cbfdeb8570fca73951684c674eb33c4240e236928ba1197d6b385c40454c3980f6f764131149dbba80756b7b18c5951a8630a6692fdb30227b431175f793a6e39479e8ad8b4b4beca6faabf9fc243b9be47447229524487f5f04cf6661ec818a3756221360bfeee3ccaec9a6dc67694b791a80957b28f11f15fd81eaeb361e4c9f907d3ceb4176f9947b513f8cd89d77044adae7c7f631f27a2e40a8d655a9c73515c796b17a39d0e9de675d62bf785c1e0d65a937c65aadacf788b2dfc14e2"

    invoke-direct {p0, v3}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p0, Landroid/content/pm/Signature;

    const-string v3, "308204d4308203bca003020102020900b830e7f5ede090a8300d06092a864886f70d01010505003081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d301e170d3131303632323132323531325a170d3338313130373132323531325a3081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d30820120300d06092a864886f70d01010105000382010d003082010802820101009a280ff8cebd5954fbac141d450be91a980a6597b379cb64a19bc4ab39aecb5f06fe2599d3767bb0c27e3e8ac3846cf0b80c09817f8d22be8a55418a068c6983958ffc233a99cd793bc468b0bda139b87ff1550e5ce184647214a1fa4fe2121a0ecdbb1cd33c644c06e7b70455ff097a4f8c51eca2ebefb4602b5d8bb6ed811ec959c1e99e8f353667703563c3c3277bbbd872fe7fa84bd8041efa98d32bb35c44d9c55aa8e766da065176722103fdb63677392c94bd20f5a5ac5c780046bc729a2eec3575a05ddb39836235c8c939f95493aa8f32dd7e7016392716219f0c5fe48874f283af0c217b4c08536b5df7bc302c9e2af08db61ecb49a198c7c4bd2b020103a382010b30820107301d0603551d0e041604144d2270829d5cf4a65bf55a756224bea659c2dfda3081d70603551d230481cf3081cc80144d2270829d5cf4a65bf55a756224bea659c2dfdaa181a8a481a53081a2310b3009060355040613024b52311430120603550408130b536f757468204b6f726561311330110603550407130a5375776f6e2043697479311c301a060355040a131353616d73756e6720436f72706f726174696f6e310c300a060355040b1303444d43311530130603550403130c53616d73756e6720436572743125302306092a864886f70d0109011616616e64726f69642e6f734073616d73756e672e636f6d820900b830e7f5ede090a8300c0603551d13040530030101ff300d06092a864886f70d01010505000382010100751ea54edeb751de01436db8009352bee64209020fe40641ac09d0016c807fd89258aca374299520e30bc79e77a161c98ddb8ccfc9c8184969114e4478d1b1b374a97e52e07e056dd6b6de5b063c12203e55e284d1de58af2fc6e43c198857b87ac9a472633b8a1cd7e6ebc4e2d675b680d1844d86ab7569129d24e2bcf10cddb2e66c85c1335a3d6479749152058a27135440b795bf509d78009fbda18a6c0cb31b741f79a4ac189d44fd04f65887bb9d950cc2b6f43275e71900fba03b06a9ab9ecd58af0f8c2e0b3569197b043da0601563b0af26a0f52c4b7e834c7ccf5dec4d330d8fd0a049360cd3d9ef0bff09b9812c9ba406c8a6650688b0919a040b"

    invoke-direct {p0, v3}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v0, v3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p0, Landroid/content/pm/Signature;

    const-string v3, "3082019930820102a003020102020453c4e05c300d06092a864886f70d01010505003010310e300c06035504031305534e6f74653020170d3134303731353038303334305a180f32303634303730323038303334305a3010310e300c06035504031305534e6f746530819f300d06092a864886f70d010101050003818d003081890281810086ea0fdd5d2d24395d5608f07e426425f0108dc0fa936930595f19121a4e16a1f6bc69fd778d68bc9f7f90ccf97f43bc5606a5d3530489c91c5dd0fea3dbb9e26988d07a2ee7fc75286a986f2bd1a392ce72037e1da11c2735f533a261bc635eb1e27351cf1a8675bc49edfaa20958cca288cf0bdc2dc5e26021710cbac218110203010001300d06092a864886f70d01010505000381810085284876d9245aeff4a67462f165fc3e564c75cdf9df8231f0755b63be2d300c58b678908f4ba267f62331aee6926d30bceabf8247aa99274645cbf4251c4b8b036244dd749f42a8b1d56e6b85801c897df4e133561bdfb4f31c07249e18c7396eb6e27ba6ab94891de75f1101535509469b8b1ad0301948eb924e7f23e7d061"

    invoke-direct {p0, v3}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x8

    invoke-virtual {v0, v3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p0, Landroid/content/pm/Signature;

    const-string v4, "3082036d30820255a00302010202041f897dc7300d06092a864886f70d01010b05003067310c300a06035504061303313233310f300d060355040813064b6f72657261310e300c060355040713054b6f7265613110300e060355040a130753616d73756e673110300e060355040b130753616d73756e6731123010060355040313095320506c616e6e6572301e170d3134313033313037353234305a170d3434313032333037353234305a3067310c300a06035504061303313233310f300d060355040813064b6f72657261310e300c060355040713054b6f7265613110300e060355040a130753616d73756e673110300e060355040b130753616d73756e6731123010060355040313095320506c616e6e657230820122300d06092a864886f70d01010105000382010f003082010a0282010100c603fc8e8ba7d735220fcc7cd4809259125b9c97885704350cef4939e48b3bb586269ee9d6a7e3bedc54f84a28b242d7d6e4df32a41cc251abc582d0b6d5a985641704c9d47f229214b287d42bf69ed1cdfb164d20a6964e501a35f87042a10b4b3529fe795211f5cf056ed9400a65e768c5a5d84d4d8585fcba7c1b400228b84b435c8dbb41c33e8930475d14a200575772e637d4713e9aa760b231a881619a6e5b78fc6749994852a1446922b9d764bdd184a78b75f8bde7c9027f352401be7426ad04df4aa0e78c9b044cbae94b815d409dd88f83b9f199fd9abcf2d1ef8e7c18094114da8e507fea3de223772391cd23849198d23ce8a464b72a0d5e0e790203010001a321301f301d0603551d0e0416041480c6c8dee582e4d3a432e5066bc8685f7670e8b4300d06092a864886f70d01010b05000382010100290f24d654062a44825c85e33b41bd1b612a7417372952e4ab1a80300853d6040f4e03419920cda1063b82d00e5aec5d345193d067692633688364e92ade2a181950378df5cf36198a09bbb6d718a4a3b6aa89243b0fad02d9a7d79e13ff3ac3d96c0e2cd5e928c4fad6b71ece525c0a75db27fe3b457647b057271177ab1b65a35a3b8122d04520afeaadee7f4e1c33a6bc75d3b5019bd90802eaeab1b729a86468871a0083e09f431d7234fc426b8625a71839fc8640b9ef8b22492b421a5c6fa4bb138ea289f94ed8846a0cdbb6ecb7de4c068d1eaeb777bb36a5d77f73ca8d6747f4fe528151a79fdf3c27568a9441ebddeb282edca76725413ad09af71f"

    invoke-direct {p0, v4}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x10

    invoke-virtual {v0, v4, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p0, Landroid/content/pm/Signature;

    const-string v5, "308203663082024ea00302010202045334d369300d06092a864886f70d01010505003074310b3009060355040613024b52311430120603550408130b4779656f6e6767692d446f310e300c060355040713055375776f6e311c301a060355040a131353616d73756e6720456c656374726f6e696373310c300a060355040b13034d5343311330110603550403130a4d75736963526164696f3020170d3134303332383031343230315a180f32303634303331393031343230315a3074310b3009060355040613024b52311430120603550408130b4779656f6e6767692d446f310e300c060355040713055375776f6e311c301a060355040a131353616d73756e6720456c656374726f6e696373310c300a060355040b13034d5343311330110603550403130a4d75736963526164696f30820122300d06092a864886f70d01010105000382010f003082010a028201010083819270421a4a140b6ea27f213a10362b93b58fbc969e35f96941d40570191d767ff2b91927887a5d6829d30177747caa2cc57c7754fb3c59265cae7a5e2419e29c5c0e1925c6019f3cbb38195eee37c7ae8e0fc15d1b1bcac875d821dcd92a7417831c3d14daf1c514ef68d03ff2e50b28a4dab757451d79b84fc7d59fc5024939bd376569bbf53a6bae31faf8c2f7f657d31d30748875fe3329776c95a4da0f8c33fa4d5f9557e8d80bf2113d3f9fadca5d76545887cf59468dabd6cf64785306cf7f301d5cb40238ef97c2b868a7ba94cda3c6f3a30ca8c3b772061628016738d9d5d842ea9d11b00c20ef32ffb8b78e32141b2697389f21bdf1423b79750203010001300d06092a864886f70d0101050500038201010031ab11fb167b839e6f2b02b6e8d5eae010d3fbb20b310817fe350c75d3d2eede4cb53cb781f9a116e64aceeff9b40bd080a83a88286b2d0372e052a75ee2900d655d541ac682bdf18798e88ebb5873947f8c53b8a9d73ab2c536182daa8dafe05f70f87ed0058a8e4d065abe77cb2534083d785ae9577a6d1ca7342c9db0de4d4520d11633f519cbb993a009bc4e1e1973835b61807b48469bacd74b5e849e03aeeb69e2ca6c9cdda29c67196dad838ef8121024dccd3055e53e0f88948ed8291999aef53f401a4b127bccc9d32aa00ffd2169a36b1909c5efcfce2ea77871d510e8e8e6617c5bc84b666ff0340f0ac7e2bbd3609749b54aa8573ec5564441b3"

    invoke-direct {p0, v5}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x20

    invoke-virtual {v0, v5, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object p0, Ltm/a;->i:Ljava/lang/Boolean;

    if-nez p0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "com.samsung.feature.samsung_experience_mobile_lite"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Ltm/a;->i:Ljava/lang/Boolean;

    :cond_0
    sget-object p0, Ltm/a;->i:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Landroid/content/pm/Signature;

    const-string p1, "3082041E30820306A003020102020601670C2687F3300D06092A864886F70D01010505003081C4310B3009060355040613024B52311A30180603550408131152657075626C6963206F66204B6F726561311330110603550407130A5375776F6E204369747931253023060355040A131C53616D73756E6720456C656374726F6E69637320436F2E204C74642E31273025060355040B131E4D6F62696C6520436F6D6D756E69636174696F6E7320427573696E657373313430320603550403132B53616D73756E6720506C6174666F726D204B657920666F72206E6F6E2D47616C61787920646576696365733020170D3138313131333038313833315A180F32313138313131323135303030305A3081C4310B3009060355040613024B52311A30180603550408131152657075626C6963206F66204B6F726561311330110603550407130A5375776F6E204369747931253023060355040A131C53616D73756E6720456C656374726F6E69637320436F2E204C74642E31273025060355040B131E4D6F62696C6520436F6D6D756E69636174696F6E7320427573696E657373313430320603550403132B53616D73756E6720506C6174666F726D204B657920666F72206E6F6E2D47616C617879206465766963657330820122300D06092A864886F70D01010105000382010F003082010A0282010100F7049AE9AA6C64C27EBCF799F32BD9118C2870A54B4C9CD200AA33D2F332903B2A6430C608AAC3038B65F644D7A82127EC187099BEB680C71D3593D2522F94C894C018FB8FB08D3282BEA8FEAFE902CE1A11DA806D63366F514B97C6E286221537F758ECE2BCB0B2278C4AE9217FF1C078DDB9401CE490F07557B50F6DDBBE43AACAE52849A5E465010AF4BDF13EAE532771F6C8DC370FE715988D615E67DFF7870BD4393490D17AB71584DBE7EB549DF5B402FB7F0B4DB5CC86E4A818601A183FE94A4A2BAFD29367507F131490AC3E4E38C61F9F86C82CF2B583656B95139CE4E46C3CE04D9A9587316A47062CED72E186D546BCC39896491AD3242BB658B70203010001A3123010300E0603551D0F0101FF0404030205A0300D06092A864886F70D010105050003820101003347014EA4D8C43A387B28331FD3BA02A4AEE7B9ECD340BCE8E517C21EE6CC0E295D999AC5E68352CA59F30B82AA2C0736715CC20710338C34BEACEC99BA7A153CEAD3EC03640F6B764DCFA0FABFA4DF5972B7ABBECF532238AE1A1E2B404379F065C4EA8D148F60EB6F51C783B82B28BC97CC4486BFB08F9BBA956323044B67D4FEFB560C44FA18AEB397C0D87841295DE021BE9599396A0E734D2EC69DDE9B70545DB7AA106901437F07DC6D26F99D97B83380BAD7B42536A47742935FE143684D8F31F07DF44A7C274EAA33BA51863DBE57A1BC66CB988A97ED17F0F86E596C03A511391EC72DC4C79C039657D8B4B4DDD8A2910FA4872A3935D93A6947AD"

    invoke-direct {p0, p1}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x40

    invoke-virtual {v0, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "com.samsung.android.snote.widget.bended"

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "com.samsung.android.splanner.widget.bended"

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "com.samsung.radio"

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static a(Landroid/content/Context;)Lhk/b;
    .locals 1

    sget-object v0, Lhk/b;->d:Lhk/b;

    if-nez v0, :cond_0

    new-instance v0, Lhk/b;

    invoke-direct {v0, p0}, Lhk/b;-><init>(Landroid/content/Context;)V

    sput-object v0, Lhk/b;->d:Lhk/b;

    :cond_0
    sget-object p0, Lhk/b;->d:Lhk/b;

    return-object p0
.end method


# virtual methods
.method public final b(ILjava/lang/String;)Z
    .locals 11

    invoke-static {}, Ltm/a;->D()Lbk/b;

    move-result-object v0

    iget-object v1, v0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v1, Lbk/a;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    new-instance v1, Lbk/a;

    invoke-direct {v1, v2}, Lbk/a;-><init>(Landroid/support/v4/media/e;)V

    iput-object v1, v0, Lbk/b;->h:Ljava/lang/Object;

    :cond_0
    iget-object v1, v0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v1, Lbk/a;

    const-string v3, "getPackageManager"

    invoke-virtual {v1, v3}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x2

    aput-object v7, v6, v8

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p2, v5, v3

    const-wide/16 v9, 0x40

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v5, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v8

    const-string p1, "getPackageInfo"

    invoke-virtual {v0, v1, p1, v6, v5}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object v2, p1

    check-cast v2, Landroid/content/pm/PackageInfo;

    :cond_1
    if-nez v2, :cond_2

    return v3

    :cond_2
    iget-object p1, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 p1, p1, 0x81

    if-eqz p1, :cond_3

    return v4

    :cond_3
    sget-object p1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v0, "eng"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "userdebug"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    iget-object p1, v2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/16 v0, 0x47

    invoke-virtual {p0, p1, v0}, Lhk/b;->c([Landroid/content/pm/Signature;I)Z

    move-result v0

    if-eqz v0, :cond_5

    return v4

    :cond_5
    iget-object v0, p0, Lhk/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object p2, v1

    :cond_7
    iget-object v0, p0, Lhk/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lhk/b;->c([Landroid/content/pm/Signature;I)Z

    move-result p0

    return p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "illegal classloader("

    const-string v0, ")"

    invoke-static {p1, p2, v0}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    :goto_0
    return v4
.end method

.method public final c([Landroid/content/pm/Signature;I)Z
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x7

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    shl-int v3, v4, v2

    and-int v4, p2, v3

    if-eqz v4, :cond_0

    iget-object v4, p0, Lhk/b;->a:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/Signature;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_4

    array-length p0, p1

    move p2, v1

    :goto_1
    if-ge p2, p0, :cond_4

    aget-object v2, p1, p2

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/Signature;

    if-eqz v5, :cond_2

    invoke-virtual {v5, v2}, Landroid/content/pm/Signature;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_4
    return v1
.end method
