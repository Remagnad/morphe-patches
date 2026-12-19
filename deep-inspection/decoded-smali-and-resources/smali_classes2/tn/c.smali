.class public final Ltn/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lxn/i;

.field public static final e:Lxn/i;

.field public static final f:Lxn/i;

.field public static final g:Lxn/i;

.field public static final h:Lxn/i;

.field public static final i:Lxn/i;


# instance fields
.field public final a:Lxn/i;

.field public final b:Lxn/i;

.field public final c:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, ":"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->d:Lxn/i;

    const-string v0, ":status"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->e:Lxn/i;

    const-string v0, ":method"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->f:Lxn/i;

    const-string v0, ":path"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->g:Lxn/i;

    const-string v0, ":scheme"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->h:Lxn/i;

    const-string v0, ":authority"

    invoke-static {v0}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v0

    sput-object v0, Ltn/c;->i:Lxn/i;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object p1

    invoke-static {p2}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    return-void
.end method

.method public constructor <init>(Lxn/i;Ljava/lang/String;)V
    .locals 0

    .line 2
    invoke-static {p2}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    return-void
.end method

.method public constructor <init>(Lxn/i;Lxn/i;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Ltn/c;->a:Lxn/i;

    .line 5
    iput-object p2, p0, Ltn/c;->b:Lxn/i;

    .line 6
    invoke-virtual {p1}, Lxn/i;->j()I

    move-result p1

    add-int/lit8 p1, p1, 0x20

    invoke-virtual {p2}, Lxn/i;->j()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Ltn/c;->c:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Ltn/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Ltn/c;

    iget-object v0, p1, Ltn/c;->a:Lxn/i;

    iget-object v2, p0, Ltn/c;->a:Lxn/i;

    invoke-virtual {v2, v0}, Lxn/i;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Ltn/c;->b:Lxn/i;

    iget-object p1, p1, Ltn/c;->b:Lxn/i;

    invoke-virtual {p0, p1}, Lxn/i;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Ltn/c;->a:Lxn/i;

    invoke-virtual {v0}, Lxn/i;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Ltn/c;->b:Lxn/i;

    invoke-virtual {p0}, Lxn/i;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ltn/c;->a:Lxn/i;

    invoke-virtual {v1}, Lxn/i;->m()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object p0, p0, Ltn/c;->b:Lxn/i;

    invoke-virtual {p0}, Lxn/i;->m()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const-string p0, "%s: %s"

    invoke-static {p0, v0}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
