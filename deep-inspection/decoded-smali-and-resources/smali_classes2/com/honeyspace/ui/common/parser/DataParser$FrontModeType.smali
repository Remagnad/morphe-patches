.class final enum Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/DataParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FrontModeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

.field public static final enum EASY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

.field public static final enum HOME_ONLY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

.field public static final enum NONE:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

.field public static final enum ONE_UI_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;


# instance fields
.field private final fileName:Ljava/lang/String;

.field private final postFix:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->ONE_UI_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->HOME_ONLY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->EASY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->NONE:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    const-string v1, "ONE_UI_FRONT"

    const/4 v2, 0x0

    const-string v3, "default_front_workspace"

    const-string v4, ""

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->ONE_UI_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    const/4 v1, 0x1

    const-string v2, "_homeOnly"

    const-string v5, "HOME_ONLY_FRONT"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->HOME_ONLY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    const/4 v1, 0x2

    const-string v2, "_easy"

    const-string v5, "EASY_FRONT"

    invoke-direct {v0, v5, v1, v3, v2}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->EASY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    const-string v1, "NONE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v4, v4}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->NONE:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-static {}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->$values()[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->$VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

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

    iput-object p3, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->postFix:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->$VALUES:[Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    return-object v0
.end method


# virtual methods
.method public final fullFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->fileName:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->postFix:Ljava/lang/String;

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

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->fileName:Ljava/lang/String;

    return-object p0
.end method

.method public final getPostFix()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->postFix:Ljava/lang/String;

    return-object p0
.end method
