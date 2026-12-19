.class public final enum Lof/a;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lof/a;

.field public static final enum h:Lof/a;

.field public static final enum i:Lof/a;

.field public static final synthetic j:[Lof/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lof/a;

    const-string v1, "CELL_LAYOUT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lof/a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lof/a;->e:Lof/a;

    new-instance v1, Lof/a;

    const-string v3, "PLUS_PAGE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lof/a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lof/a;->h:Lof/a;

    new-instance v3, Lof/a;

    const-string v5, "MINUS_ONE_EDIT_PAGE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lof/a;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lof/a;->i:Lof/a;

    const/4 v5, 0x3

    new-array v5, v5, [Lof/a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lof/a;->j:[Lof/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lof/a;
    .locals 1

    const-class v0, Lof/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lof/a;

    return-object p0
.end method

.method public static values()[Lof/a;
    .locals 1

    sget-object v0, Lof/a;->j:[Lof/a;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lof/a;

    return-object v0
.end method
