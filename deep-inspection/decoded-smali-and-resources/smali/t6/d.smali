.class public final Lt6/d;
.super Lxn/s;
.source "SourceFile"


# instance fields
.field public final synthetic l:Landroid/content/Context;

.field public final synthetic m:Landroid/text/TextPaint;

.field public final synthetic n:Lxn/s;

.field public final synthetic o:Lt6/e;


# direct methods
.method public constructor <init>(Lt6/e;Landroid/content/Context;Landroid/text/TextPaint;Lxn/s;)V
    .locals 0

    iput-object p1, p0, Lt6/d;->o:Lt6/e;

    iput-object p2, p0, Lt6/d;->l:Landroid/content/Context;

    iput-object p3, p0, Lt6/d;->m:Landroid/text/TextPaint;

    iput-object p4, p0, Lt6/d;->n:Lxn/s;

    invoke-direct {p0}, Lxn/s;-><init>()V

    return-void
.end method


# virtual methods
.method public final T(I)V
    .locals 0

    iget-object p0, p0, Lt6/d;->n:Lxn/s;

    invoke-virtual {p0, p1}, Lxn/s;->T(I)V

    return-void
.end method

.method public final U(Landroid/graphics/Typeface;Z)V
    .locals 3

    iget-object v0, p0, Lt6/d;->m:Landroid/text/TextPaint;

    iget-object v1, p0, Lt6/d;->o:Lt6/e;

    iget-object v2, p0, Lt6/d;->l:Landroid/content/Context;

    invoke-virtual {v1, v2, v0, p1}, Lt6/e;->g(Landroid/content/Context;Landroid/text/TextPaint;Landroid/graphics/Typeface;)V

    iget-object p0, p0, Lt6/d;->n:Lxn/s;

    invoke-virtual {p0, p1, p2}, Lxn/s;->U(Landroid/graphics/Typeface;Z)V

    return-void
.end method
