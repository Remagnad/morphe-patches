.class public abstract Lz0/i;
.super Lz0/h;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lz0/k;)V
    .locals 0

    invoke-direct {p0, p1}, Lz0/h;-><init>(Lz0/k;)V

    return-void
.end method


# virtual methods
.method public final findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0

    iget-object p0, p0, Lz0/h;->a:Lz0/k;

    invoke-virtual {p0, p1}, Lz0/k;->b(I)Lz0/g;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    return-object p0
.end method
