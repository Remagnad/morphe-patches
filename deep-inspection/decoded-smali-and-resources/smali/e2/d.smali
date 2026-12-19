.class public final enum Le2/d;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Le2/d;

.field public static final enum i:Le2/d;

.field public static final enum j:Le2/d;

.field public static final synthetic k:[Le2/d;


# instance fields
.field public final e:I


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    new-instance v0, Le2/d;

    const v1, 0x7f07056b

    const/4 v2, 0x0

    const-string v3, "IconFramePadding"

    invoke-direct {v0, v2, v1, v3}, Le2/d;-><init>(IILjava/lang/String;)V

    sput-object v0, Le2/d;->h:Le2/d;

    new-instance v1, Le2/d;

    const v3, 0x7f070571

    const/4 v4, 0x1

    const-string v5, "LeftFramePadding"

    invoke-direct {v1, v4, v3, v5}, Le2/d;-><init>(IILjava/lang/String;)V

    sput-object v1, Le2/d;->i:Le2/d;

    new-instance v3, Le2/d;

    const v5, 0x7f070577

    const/4 v6, 0x2

    const-string v7, "TitleFramePadding"

    invoke-direct {v3, v6, v5, v7}, Le2/d;-><init>(IILjava/lang/String;)V

    sput-object v3, Le2/d;->j:Le2/d;

    const/4 v5, 0x3

    new-array v5, v5, [Le2/d;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Le2/d;->k:[Le2/d;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, Le2/d;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Le2/d;
    .locals 1

    const-class v0, Le2/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Le2/d;

    return-object p0
.end method

.method public static values()[Le2/d;
    .locals 1

    sget-object v0, Le2/d;->k:[Le2/d;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le2/d;

    return-object v0
.end method
