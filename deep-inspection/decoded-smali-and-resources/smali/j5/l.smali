.class public final enum Lj5/l;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum m:Lj5/l;

.field public static final enum n:Lj5/l;

.field public static final enum o:Lj5/l;

.field public static final enum p:Lj5/l;

.field public static final enum q:Lj5/l;

.field public static final enum r:Lj5/l;

.field public static final enum s:Lj5/l;

.field public static final enum t:Lj5/l;

.field public static final enum u:Lj5/l;

.field public static final enum v:Lj5/l;

.field public static final enum w:Lj5/l;

.field public static final enum x:Lj5/l;

.field public static final synthetic y:[Lj5/l;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:[C

.field public final i:[B

.field public final j:I

.field public final k:Z

.field public final l:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 17

    new-instance v0, Lj5/l;

    const-string v1, "NOT_AVAILABLE"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lj5/l;->m:Lj5/l;

    new-instance v1, Lj5/l;

    const-string v4, "START_OBJECT"

    const/4 v5, 0x1

    const-string v6, "{"

    invoke-direct {v1, v4, v5, v6, v5}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lj5/l;->n:Lj5/l;

    new-instance v4, Lj5/l;

    const-string v6, "END_OBJECT"

    const/4 v7, 0x2

    const-string v8, "}"

    invoke-direct {v4, v6, v7, v8, v7}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lj5/l;->o:Lj5/l;

    new-instance v6, Lj5/l;

    const-string v8, "START_ARRAY"

    const/4 v9, 0x3

    const-string v10, "["

    invoke-direct {v6, v8, v9, v10, v9}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v6, Lj5/l;->p:Lj5/l;

    new-instance v8, Lj5/l;

    const-string v10, "END_ARRAY"

    const/4 v11, 0x4

    const-string v12, "]"

    invoke-direct {v8, v10, v11, v12, v11}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v8, Lj5/l;->q:Lj5/l;

    new-instance v10, Lj5/l;

    const-string v12, "FIELD_NAME"

    const/4 v13, 0x5

    invoke-direct {v10, v12, v13, v3, v13}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v10, Lj5/l;->r:Lj5/l;

    new-instance v12, Lj5/l;

    const-string v14, "VALUE_EMBEDDED_OBJECT"

    const/4 v15, 0x6

    const/16 v13, 0xc

    invoke-direct {v12, v14, v15, v3, v13}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v14, Lj5/l;

    const-string v11, "VALUE_STRING"

    const/4 v9, 0x7

    invoke-direct {v14, v11, v9, v3, v15}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lj5/l;->s:Lj5/l;

    new-instance v11, Lj5/l;

    const-string v15, "VALUE_NUMBER_INT"

    const/16 v7, 0x8

    invoke-direct {v11, v15, v7, v3, v9}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v11, Lj5/l;->t:Lj5/l;

    new-instance v15, Lj5/l;

    const-string v9, "VALUE_NUMBER_FLOAT"

    const/16 v5, 0x9

    invoke-direct {v15, v9, v5, v3, v7}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v15, Lj5/l;->u:Lj5/l;

    new-instance v3, Lj5/l;

    const-string v9, "VALUE_TRUE"

    const/16 v7, 0xa

    const-string v2, "true"

    invoke-direct {v3, v9, v7, v2, v5}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v3, Lj5/l;->v:Lj5/l;

    new-instance v2, Lj5/l;

    const-string v9, "VALUE_FALSE"

    const/16 v5, 0xb

    const-string v13, "false"

    invoke-direct {v2, v9, v5, v13, v7}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lj5/l;->w:Lj5/l;

    new-instance v9, Lj5/l;

    const-string v13, "VALUE_NULL"

    const-string v7, "null"

    move-object/from16 v16, v2

    const/16 v2, 0xc

    invoke-direct {v9, v13, v2, v7, v5}, Lj5/l;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v9, Lj5/l;->x:Lj5/l;

    const/16 v2, 0xd

    new-array v2, v2, [Lj5/l;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v4, v2, v0

    const/4 v0, 0x3

    aput-object v6, v2, v0

    const/4 v0, 0x4

    aput-object v8, v2, v0

    const/4 v0, 0x5

    aput-object v10, v2, v0

    const/4 v0, 0x6

    aput-object v12, v2, v0

    const/4 v0, 0x7

    aput-object v14, v2, v0

    const/16 v0, 0x8

    aput-object v11, v2, v0

    const/16 v0, 0x9

    aput-object v15, v2, v0

    const/16 v0, 0xa

    aput-object v3, v2, v0

    aput-object v16, v2, v5

    const/16 v0, 0xc

    aput-object v9, v2, v0

    sput-object v2, Lj5/l;->y:[Lj5/l;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 2

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    if-nez p3, :cond_0

    const/4 p2, 0x0

    iput-object p2, p0, Lj5/l;->e:Ljava/lang/String;

    iput-object p2, p0, Lj5/l;->h:[C

    iput-object p2, p0, Lj5/l;->i:[B

    goto :goto_1

    :cond_0
    iput-object p3, p0, Lj5/l;->e:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    iput-object p2, p0, Lj5/l;->h:[C

    array-length p2, p2

    new-array p3, p2, [B

    iput-object p3, p0, Lj5/l;->i:[B

    move p3, p1

    :goto_0
    if-ge p3, p2, :cond_1

    iget-object v0, p0, Lj5/l;->i:[B

    iget-object v1, p0, Lj5/l;->h:[C

    aget-char v1, v1, p3

    int-to-byte v1, v1

    aput-byte v1, v0, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iput p4, p0, Lj5/l;->j:I

    const/4 p2, 0x1

    if-eq p4, p2, :cond_3

    const/4 p3, 0x3

    if-ne p4, p3, :cond_2

    goto :goto_2

    :cond_2
    move p3, p1

    goto :goto_3

    :cond_3
    :goto_2
    move p3, p2

    :goto_3
    iput-boolean p3, p0, Lj5/l;->k:Z

    const/4 p3, 0x2

    if-eq p4, p3, :cond_4

    const/4 p3, 0x4

    if-ne p4, p3, :cond_5

    :cond_4
    move p1, p2

    :cond_5
    iput-boolean p1, p0, Lj5/l;->l:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lj5/l;
    .locals 1

    const-class v0, Lj5/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lj5/l;

    return-object p0
.end method

.method public static values()[Lj5/l;
    .locals 1

    sget-object v0, Lj5/l;->y:[Lj5/l;

    invoke-virtual {v0}, [Lj5/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj5/l;

    return-object v0
.end method
