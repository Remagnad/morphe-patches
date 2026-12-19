.class final enum Lcom/honeyspace/ui/common/parser/DataParser$ModeType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/DataParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ModeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/parser/DataParser$ModeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum FOLDABLE_EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum HOME_ONLY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum HOME_ONLY_KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field public static final enum ONE_UI:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;


# instance fields
.field private final fileName:Ljava/lang/String;

.field private final postFix:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;
    .locals 3

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->ONE_UI:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY_KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->FOLDABLE_EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const-string v1, "ONE_UI"

    const/4 v2, 0x0

    const-string v3, "default_workspace"

    const-string v4, ""

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->ONE_UI:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x1

    const-string v2, "_homeOnly"

    const-string v5, "HOME_ONLY"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x2

    const-string v2, "_easy"

    const-string v5, "EASY"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x3

    const-string v2, "_knox"

    const-string v5, "KNOX"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x4

    const-string v2, "_homeonly_knox"

    const-string v5, "HOME_ONLY_KNOX"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY_KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x5

    const-string v2, "dex_default_workspace"

    const-string v5, "DEX"

    invoke-direct {v0, v5, v1, v2, v4}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    const/4 v1, 0x6

    const-string v2, "_easy_4x4"

    const-string v4, "FOLDABLE_EASY"

    invoke-direct {v0, v4, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->FOLDABLE_EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-static {}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->$values()[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->$VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->postFix:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$ModeType;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->$VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    return-object v0
.end method


# virtual methods
.method public final fullFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fileName:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->postFix:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getFileName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fileName:Ljava/lang/String;

    return-object p0
.end method

.method public final getPostFix()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->postFix:Ljava/lang/String;

    return-object p0
.end method
