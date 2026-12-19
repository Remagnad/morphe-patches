.class public final Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

.field public static final KEY_EASY_MODE_WIDGET_DARK_MODE_MATCH:Ljava/lang/String; = "easy_mode_widget_dark_mode_match_"

.field public static final KEY_EASY_MODE_WIDGET_THEME:Ljava/lang/String; = "easy_mode_widget_theme_"

.field public static final KEY_EASY_MODE_WIDGET_TRANSPARENCY:Ljava/lang/String; = "easy_mode_widget_transparency_"

.field public static final KEY_EASY_MODE_WIDGET_TYPE:Ljava/lang/String; = "easy_mode_type_"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
