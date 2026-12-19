.class public abstract enum Lq7/w0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lq7/u0;

.field public static final enum h:Lq7/v0;

.field public static final synthetic i:[Lq7/w0;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lq7/u0;

    invoke-direct {v0}, Lq7/u0;-><init>()V

    sput-object v0, Lq7/w0;->e:Lq7/u0;

    new-instance v1, Lq7/v0;

    invoke-direct {v1}, Lq7/v0;-><init>()V

    sput-object v1, Lq7/w0;->h:Lq7/v0;

    const/4 v2, 0x2

    new-array v2, v2, [Lq7/w0;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lq7/w0;->i:[Lq7/w0;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lq7/w0;
    .locals 1

    const-class v0, Lq7/w0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lq7/w0;

    return-object p0
.end method

.method public static values()[Lq7/w0;
    .locals 1

    sget-object v0, Lq7/w0;->i:[Lq7/w0;

    invoke-virtual {v0}, [Lq7/w0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq7/w0;

    return-object v0
.end method


# virtual methods
.method public abstract a(Lq7/x0;)I
.end method

.method public abstract b(Lq7/x0;)J
.end method
