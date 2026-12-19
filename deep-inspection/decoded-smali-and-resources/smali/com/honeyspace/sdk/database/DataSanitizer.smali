.class public interface abstract Lcom/honeyspace/sdk/database/DataSanitizer;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/DataSanitizer$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract sanitize()V
.end method

.method public abstract sanitizeAppWidget(Landroid/appwidget/AppWidgetHost;)V
.end method

.method public abstract sanitizeDeepShortcut()V
.end method

.method public abstract updateDeepShortcutPinnedState(Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract updateWrongContainerItemsForFold(Z)V
.end method
