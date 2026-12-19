.class public interface abstract Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

.field public static final KEY_EASY_MODE_WIDGET_DARK_MODE_MATCH:Ljava/lang/String; = "easy_mode_widget_dark_mode_match_"

.field public static final KEY_EASY_MODE_WIDGET_THEME:Ljava/lang/String; = "easy_mode_widget_theme_"

.field public static final KEY_EASY_MODE_WIDGET_TRANSPARENCY:Ljava/lang/String; = "easy_mode_widget_transparency_"

.field public static final KEY_EASY_MODE_WIDGET_TYPE:Ljava/lang/String; = "easy_mode_type_"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->Companion:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getDarkModeMatch()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getTheme()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getTransparency()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getWidgetType()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract remove(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract save(Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method
