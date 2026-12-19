.class public final Ly3/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Ly3/q;

.field public static final c:Ly3/q;

.field public static final d:Ly3/q;

.field public static final e:Ly3/q;

.field public static final f:Ly3/q;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ly3/q;

    const-string v1, "LOCALE"

    invoke-direct {v0, v1}, Ly3/q;-><init>(Ljava/lang/String;)V

    sput-object v0, Ly3/q;->b:Ly3/q;

    new-instance v0, Ly3/q;

    const-string v1, "LEFT_TO_RIGHT"

    invoke-direct {v0, v1}, Ly3/q;-><init>(Ljava/lang/String;)V

    sput-object v0, Ly3/q;->c:Ly3/q;

    new-instance v0, Ly3/q;

    const-string v1, "RIGHT_TO_LEFT"

    invoke-direct {v0, v1}, Ly3/q;-><init>(Ljava/lang/String;)V

    sput-object v0, Ly3/q;->d:Ly3/q;

    new-instance v0, Ly3/q;

    const-string v1, "TOP_TO_BOTTOM"

    invoke-direct {v0, v1}, Ly3/q;-><init>(Ljava/lang/String;)V

    sput-object v0, Ly3/q;->e:Ly3/q;

    new-instance v0, Ly3/q;

    const-string v1, "BOTTOM_TO_TOP"

    invoke-direct {v0, v1}, Ly3/q;-><init>(Ljava/lang/String;)V

    sput-object v0, Ly3/q;->f:Ly3/q;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly3/q;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ly3/q;->a:Ljava/lang/String;

    return-object p0
.end method
