.class public interface abstract Lcom/honeyspace/sdk/HoneySpace;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneySpace$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract clearHoney()V
.end method

.method public abstract compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "[B",
            "Landroid/os/Bundle;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract configurationChanged(Landroid/content/Context;Landroid/content/res/Configuration;IZ)V
.end method

.method public abstract dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V
.end method

.method public abstract enterAnimationComplete()V
.end method

.method public abstract extractSpaceData(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract getHomeView()Landroid/view/View;
.end method

.method public abstract getRootView()Landroid/view/View;
.end method

.method public abstract onActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
.end method

.method public abstract onCreate()V
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onNewIntent(Landroid/content/Intent;)V
.end method

.method public abstract onSaveInstanceState(Landroid/os/Bundle;)V
.end method
