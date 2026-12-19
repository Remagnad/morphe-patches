.class public final Ly0/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic a:Ly0/x;


# direct methods
.method public constructor <init>(Landroid/view/View;Ly0/x;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Ly0/p0;->a:Ly0/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-static {p1, p2}, Ly0/y1;->f(Landroid/view/View;Landroid/view/WindowInsets;)Ly0/y1;

    move-result-object p2

    iget-object p0, p0, Ly0/p0;->a:Ly0/x;

    invoke-interface {p0, p1, p2}, Ly0/x;->f(Landroid/view/View;Ly0/y1;)Ly0/y1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/y1;->e()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method
