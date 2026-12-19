.class public final Lhk/x;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static e:Lhk/x;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lhk/x;
    .locals 1

    sget-object v0, Lhk/x;->e:Lhk/x;

    if-nez v0, :cond_0

    new-instance v0, Lhk/x;

    invoke-direct {v0}, Lhk/x;-><init>()V

    sput-object v0, Lhk/x;->e:Lhk/x;

    :cond_0
    sget-object v0, Lhk/x;->e:Lhk/x;

    return-object v0
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget p0, p0, Lhk/x;->c:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lhk/x;->a:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lhk/x;->b:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lhk/x;->d:I

    return p0
.end method
