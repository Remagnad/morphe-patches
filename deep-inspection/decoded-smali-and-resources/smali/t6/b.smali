.class public final Lt6/b;
.super Lxn/s;
.source "SourceFile"


# instance fields
.field public final l:Landroid/graphics/Typeface;

.field public final m:Lt6/a;

.field public n:Z


# direct methods
.method public constructor <init>(Lt6/a;Landroid/graphics/Typeface;)V
    .locals 0

    invoke-direct {p0}, Lxn/s;-><init>()V

    iput-object p2, p0, Lt6/b;->l:Landroid/graphics/Typeface;

    iput-object p1, p0, Lt6/b;->m:Lt6/a;

    return-void
.end method


# virtual methods
.method public final T(I)V
    .locals 0

    iget-boolean p1, p0, Lt6/b;->n:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lt6/b;->m:Lt6/a;

    iget-object p0, p0, Lt6/b;->l:Landroid/graphics/Typeface;

    invoke-interface {p1, p0}, Lt6/a;->c(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method

.method public final U(Landroid/graphics/Typeface;Z)V
    .locals 0

    iget-boolean p2, p0, Lt6/b;->n:Z

    if-nez p2, :cond_0

    iget-object p0, p0, Lt6/b;->m:Lt6/a;

    invoke-interface {p0, p1}, Lt6/a;->c(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method
