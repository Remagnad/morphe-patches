.class final enum Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/model/FolderStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IconShapeId"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

.field public static final enum SHAPE_CIRCLE:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

.field public static final enum SHAPE_HEXAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

.field public static final enum SHAPE_OCTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

.field public static final enum SHAPE_PENTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

.field public static final enum SHAPE_ROUND_RECT:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;


# instance fields
.field private final id:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_ROUND_RECT:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_OCTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_CIRCLE:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_PENTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_HEXAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x0

    sget v2, Lcom/honeyspace/ui/common/R$mipmap;->folder_round_rect:I

    const-string v3, "SHAPE_ROUND_RECT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_ROUND_RECT:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x1

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->folder_octagon:I

    const-string v3, "SHAPE_OCTAGON"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_OCTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x2

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->folder_circle:I

    const-string v3, "SHAPE_CIRCLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_CIRCLE:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x3

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->folder_pentagon:I

    const-string v3, "SHAPE_PENTAGON"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_PENTAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    const/4 v1, 0x4

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->folder_hexagon:I

    const-string v3, "SHAPE_HEXAGON"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_HEXAGON:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    invoke-static {}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->$values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->$VALUES:[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->$VALUES:[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    return-object v0
.end method


# virtual methods
.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->id:I

    return p0
.end method
