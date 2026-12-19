.class public interface abstract Lcom/honeyspace/common/plugin/HPluginManager;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/launcher/plugins/PluginListener<",
            "+",
            "Lcom/sec/android/app/launcher/plugins/Plugin;",
            ">;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation
.end method

.method public abstract removePluginListener(Ljava/lang/Class;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation
.end method
