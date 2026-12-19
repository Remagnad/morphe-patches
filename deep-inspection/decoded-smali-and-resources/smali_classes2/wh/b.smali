.class public final Lwh/b;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final synthetic o:I


# instance fields
.field public e:Lw0/h;

.field public h:Lrh/a;

.field public i:Ljava/lang/String;

.field public j:Lwh/a;

.field public k:J

.field public final l:J

.field public final m:Ly0/g;

.field public final n:Ln0/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lwh/b;->k:J

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lwh/b;->l:J

    new-instance p1, Ly0/g;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x5

    invoke-direct {p1, p0, v0, v1}, Ly0/g;-><init>(Ljava/lang/Object;Landroid/os/Looper;I)V

    iput-object p1, p0, Lwh/b;->m:Ly0/g;

    new-instance p1, Ln0/f;

    const/16 v0, 0xb

    invoke-direct {p1, v0, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lwh/b;->n:Ln0/f;

    return-void
.end method

.method public static synthetic a(Lrh/a;Lwh/b;)V
    .locals 0

    invoke-direct {p1, p0}, Lwh/b;->setCommandImpl(Lrh/a;)V

    return-void
.end method

.method private setCommandImpl(Lrh/a;)V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setCommandImpl: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommandView"

    invoke-static {v1, v0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lwh/b;->e:Lw0/h;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lwh/b;->h:Lrh/a;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lrh/a;->h:Lth/b;

    invoke-virtual {v0}, Lth/b;->a()I

    move-result v0

    iget-object v1, p1, Lrh/a;->h:Lth/b;

    invoke-virtual {v1}, Lth/b;->a()I

    move-result v1

    if-eq v0, v1, :cond_9

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_4

    iget-object v1, p1, Lrh/a;->h:Lth/b;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lth/b;->a()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_3

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    new-instance v1, Lwh/e;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0d0159

    invoke-virtual {v2, v0, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lwh/e;-><init>(Landroid/view/View;I)V

    goto :goto_1

    :cond_2
    new-instance v1, Lwh/c;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0d015e

    invoke-virtual {v2, v0, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    invoke-direct {v1, v0}, Lwh/c;-><init>(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    new-instance v1, Lwh/e;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0d015f

    invoke-virtual {v2, v0, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    invoke-direct {v1, v0, v3}, Lwh/e;-><init>(Landroid/view/View;I)V

    goto :goto_1

    :cond_4
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createCommandViewHolder: invalid command "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[CmdV-1.1.8]CommandViewHolderFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    :goto_1
    iput-object v1, p0, Lwh/b;->e:Lw0/h;

    if-nez v1, :cond_5

    return-void

    :cond_5
    iget-object v0, v1, Lw0/h;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne p0, v1, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_8
    iget-object v0, p0, Lwh/b;->e:Lw0/h;

    iget-object v0, v0, Lw0/h;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_9
    :goto_2
    iget-object v0, p0, Lwh/b;->e:Lw0/h;

    iget-object v1, p0, Lwh/b;->n:Ln0/f;

    invoke-virtual {v0, p1, v1}, Lw0/h;->g(Lrh/a;Ln0/f;)V

    iget-object v0, p0, Lwh/b;->e:Lw0/h;

    iget-object v1, p0, Lwh/b;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lw0/h;->k(Ljava/lang/String;)V

    iput-object p1, p0, Lwh/b;->h:Lrh/a;

    return-void
.end method


# virtual methods
.method public getCommand()Lrh/a;
    .locals 0

    iget-object p0, p0, Lwh/b;->h:Lrh/a;

    return-object p0
.end method

.method public setCommand(Lrh/a;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setCommand: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommandView"

    invoke-static {v1, v0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lwh/b;->k:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lwh/b;->m:Ly0/g;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-wide v4, p0, Lwh/b;->l:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_0

    invoke-direct {p0, p1}, Lwh/b;->setCommandImpl(Lrh/a;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lwh/b;->k:J

    new-instance v0, Lie/c0;

    invoke-direct {v0, v3, p0, p1}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v2, p0, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :goto_0
    return-void
.end method

.method public setCommandViewListener(Lwh/a;)V
    .locals 0

    iput-object p1, p0, Lwh/b;->j:Lwh/a;

    return-void
.end method

.method public setHighlightKeyword(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lwh/b;->i:Ljava/lang/String;

    iget-object p0, p0, Lwh/b;->e:Lw0/h;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lw0/h;->k(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setSubText(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lwh/b;->e:Lw0/h;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lw0/h;->l(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setTitleText(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lwh/b;->e:Lw0/h;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lw0/h;->m(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
