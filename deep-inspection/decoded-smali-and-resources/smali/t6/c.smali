.class public final Lt6/c;
.super Lgi/k;
.source "SourceFile"


# instance fields
.field public final synthetic q:Lxn/s;

.field public final synthetic r:Lt6/e;


# direct methods
.method public constructor <init>(Lt6/e;Lxn/s;)V
    .locals 0

    iput-object p1, p0, Lt6/c;->r:Lt6/e;

    iput-object p2, p0, Lt6/c;->q:Lxn/s;

    invoke-direct {p0}, Lgi/k;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(I)V
    .locals 2

    iget-object v0, p0, Lt6/c;->r:Lt6/e;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lt6/e;->m:Z

    iget-object p0, p0, Lt6/c;->q:Lxn/s;

    invoke-virtual {p0, p1}, Lxn/s;->T(I)V

    return-void
.end method

.method public final K(Landroid/graphics/Typeface;)V
    .locals 2

    iget-object v0, p0, Lt6/c;->r:Lt6/e;

    iget v1, v0, Lt6/e;->c:I

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, v0, Lt6/e;->n:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lt6/e;->m:Z

    iget-object p1, v0, Lt6/e;->n:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    iget-object p0, p0, Lt6/c;->q:Lxn/s;

    invoke-virtual {p0, p1, v0}, Lxn/s;->U(Landroid/graphics/Typeface;Z)V

    return-void
.end method
