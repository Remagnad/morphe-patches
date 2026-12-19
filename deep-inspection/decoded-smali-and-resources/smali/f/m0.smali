.class public final synthetic Lf/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ly0/i;


# instance fields
.field public final synthetic e:Lf/n0;


# direct methods
.method public synthetic constructor <init>(Lf/n0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf/m0;->e:Lf/n0;

    return-void
.end method


# virtual methods
.method public final superDispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    iget-object p0, p0, Lf/m0;->e:Lf/n0;

    invoke-virtual {p0, p1}, Lf/n0;->d(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
