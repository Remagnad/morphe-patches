.class public final enum Lim/l;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lim/l;

.field public static final enum i:Lim/l;

.field public static final enum j:Lim/l;

.field public static final enum k:Lim/l;

.field public static final enum l:Lim/l;

.field public static final enum m:Lim/l;

.field public static final enum n:Lim/l;

.field public static final enum o:Lim/l;

.field public static final enum p:Lim/l;

.field public static final enum q:Lim/l;

.field public static final enum r:Lim/l;

.field public static final enum s:Lim/l;

.field public static final enum t:Lim/l;

.field public static final enum u:Lim/l;

.field public static final enum v:Lim/l;

.field public static final enum w:Lim/l;

.field public static final enum x:Lim/l;

.field public static final synthetic y:[Lim/l;


# instance fields
.field public final e:I


# direct methods
.method public static constructor <clinit>()V
    .locals 20

    new-instance v0, Lim/l;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lim/l;->h:Lim/l;

    new-instance v1, Lim/l;

    const-string v3, "CANCELLED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lim/l;->i:Lim/l;

    new-instance v3, Lim/l;

    const-string v5, "UNKNOWN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lim/l;->j:Lim/l;

    new-instance v5, Lim/l;

    const-string v7, "INVALID_ARGUMENT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lim/l;->k:Lim/l;

    new-instance v7, Lim/l;

    const-string v9, "DEADLINE_EXCEEDED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lim/l;->l:Lim/l;

    new-instance v9, Lim/l;

    const-string v11, "NOT_FOUND"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lim/l;->m:Lim/l;

    new-instance v11, Lim/l;

    const-string v13, "ALREADY_EXISTS"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lim/l;->n:Lim/l;

    new-instance v13, Lim/l;

    const-string v15, "PERMISSION_DENIED"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lim/l;->o:Lim/l;

    new-instance v15, Lim/l;

    const-string v14, "RESOURCE_EXHAUSTED"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12, v12}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lim/l;->p:Lim/l;

    new-instance v14, Lim/l;

    const-string v12, "FAILED_PRECONDITION"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10, v10}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lim/l;->q:Lim/l;

    new-instance v12, Lim/l;

    const-string v10, "ABORTED"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8, v8}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lim/l;->r:Lim/l;

    new-instance v10, Lim/l;

    const-string v8, "OUT_OF_RANGE"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6, v6}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lim/l;->s:Lim/l;

    new-instance v8, Lim/l;

    const-string v6, "UNIMPLEMENTED"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4, v4}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lim/l;->t:Lim/l;

    new-instance v6, Lim/l;

    const-string v4, "INTERNAL"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2, v2}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lim/l;->u:Lim/l;

    new-instance v4, Lim/l;

    const-string v2, "UNAVAILABLE"

    move-object/from16 v17, v6

    const/16 v6, 0xe

    invoke-direct {v4, v2, v6, v6}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lim/l;->v:Lim/l;

    new-instance v2, Lim/l;

    const-string v6, "DATA_LOSS"

    move-object/from16 v18, v4

    const/16 v4, 0xf

    invoke-direct {v2, v6, v4, v4}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lim/l;->w:Lim/l;

    new-instance v6, Lim/l;

    const-string v4, "UNAUTHENTICATED"

    move-object/from16 v19, v2

    const/16 v2, 0x10

    invoke-direct {v6, v4, v2, v2}, Lim/l;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lim/l;->x:Lim/l;

    const/16 v4, 0x11

    new-array v4, v4, [Lim/l;

    const/16 v16, 0x0

    aput-object v0, v4, v16

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v7, v4, v0

    const/4 v0, 0x5

    aput-object v9, v4, v0

    const/4 v0, 0x6

    aput-object v11, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v15, v4, v0

    const/16 v0, 0x9

    aput-object v14, v4, v0

    const/16 v0, 0xa

    aput-object v12, v4, v0

    const/16 v0, 0xb

    aput-object v10, v4, v0

    const/16 v0, 0xc

    aput-object v8, v4, v0

    const/16 v0, 0xd

    aput-object v17, v4, v0

    const/16 v0, 0xe

    aput-object v18, v4, v0

    const/16 v0, 0xf

    aput-object v19, v4, v0

    aput-object v6, v4, v2

    sput-object v4, Lim/l;->y:[Lim/l;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lim/l;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lim/l;
    .locals 1

    const-class v0, Lim/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lim/l;

    return-object p0
.end method

.method public static values()[Lim/l;
    .locals 1

    sget-object v0, Lim/l;->y:[Lim/l;

    invoke-virtual {v0}, [Lim/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lim/l;

    return-object v0
.end method


# virtual methods
.method public final a()Lim/m;
    .locals 1

    sget-object v0, Lim/m;->c:Ljava/util/List;

    iget p0, p0, Lim/l;->e:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lim/m;

    return-object p0
.end method
