.class public final enum Lj5/a;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum j:Lj5/a;

.field public static final enum k:Lj5/a;

.field public static final enum l:Lj5/a;

.field public static final enum m:Lj5/a;

.field public static final enum n:Lj5/a;

.field public static final synthetic o:[Lj5/a;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Z

.field public final i:I


# direct methods
.method public static constructor <clinit>()V
    .locals 19

    new-instance v6, Lj5/a;

    const-string v2, "UTF8"

    const/4 v1, 0x0

    const-string v3, "UTF-8"

    const/4 v5, 0x0

    const/16 v4, 0x8

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lj5/a;-><init>(ILjava/lang/String;Ljava/lang/String;IZ)V

    sput-object v6, Lj5/a;->j:Lj5/a;

    new-instance v0, Lj5/a;

    const-string v9, "UTF16_BE"

    const/4 v8, 0x1

    const-string v10, "UTF-16BE"

    const/4 v12, 0x1

    const/16 v11, 0x10

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lj5/a;-><init>(ILjava/lang/String;Ljava/lang/String;IZ)V

    sput-object v0, Lj5/a;->k:Lj5/a;

    new-instance v1, Lj5/a;

    const-string v15, "UTF16_LE"

    const/4 v14, 0x2

    const-string v16, "UTF-16LE"

    const/16 v18, 0x0

    const/16 v17, 0x10

    move-object v13, v1

    invoke-direct/range {v13 .. v18}, Lj5/a;-><init>(ILjava/lang/String;Ljava/lang/String;IZ)V

    sput-object v1, Lj5/a;->l:Lj5/a;

    new-instance v2, Lj5/a;

    const-string v9, "UTF32_BE"

    const/4 v8, 0x3

    const-string v10, "UTF-32BE"

    const/16 v11, 0x20

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Lj5/a;-><init>(ILjava/lang/String;Ljava/lang/String;IZ)V

    sput-object v2, Lj5/a;->m:Lj5/a;

    new-instance v3, Lj5/a;

    const-string v15, "UTF32_LE"

    const/4 v14, 0x4

    const-string v16, "UTF-32LE"

    const/16 v17, 0x20

    move-object v13, v3

    invoke-direct/range {v13 .. v18}, Lj5/a;-><init>(ILjava/lang/String;Ljava/lang/String;IZ)V

    sput-object v3, Lj5/a;->n:Lj5/a;

    const/4 v4, 0x5

    new-array v4, v4, [Lj5/a;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object v0, v4, v5

    const/4 v0, 0x2

    aput-object v1, v4, v0

    const/4 v0, 0x3

    aput-object v2, v4, v0

    const/4 v0, 0x4

    aput-object v3, v4, v0

    sput-object v4, Lj5/a;->o:[Lj5/a;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;IZ)V
    .locals 0

    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lj5/a;->e:Ljava/lang/String;

    iput-boolean p5, p0, Lj5/a;->h:Z

    iput p4, p0, Lj5/a;->i:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lj5/a;
    .locals 1

    const-class v0, Lj5/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lj5/a;

    return-object p0
.end method

.method public static values()[Lj5/a;
    .locals 1

    sget-object v0, Lj5/a;->o:[Lj5/a;

    invoke-virtual {v0}, [Lj5/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj5/a;

    return-object v0
.end method
