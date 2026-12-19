.class public final Lcom/honeyspace/common/constants/HoneySpaceConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/constants/HoneySpaceConstants$Companion;
    }
.end annotation


# static fields
.field public static final CLOSE_RECENTS:I = 0x0

.field public static final CLOSE_RECENTS_WITHOUT_ANIM:I = 0x1

.field public static final CURRENT_SPACE_NAME_PREFERENCE_KEY:Ljava/lang/String; = "pref_current_space_name"

.field public static final Companion:Lcom/honeyspace/common/constants/HoneySpaceConstants$Companion;

.field public static final DEFAULT_DEX_SPACE_NAME:Ljava/lang/String; = "Dex"

.field public static final DEFAULT_EASY_SPACE_NAME:Ljava/lang/String; = "Easy"

.field public static final DEFAULT_HOME_ONLY_SPACE_NAME:Ljava/lang/String; = "HomeOnly"

.field public static final DEFAULT_ONE_UI_HOME_SPACE_NAME:Ljava/lang/String; = "OneUI"

.field public static final HONEY_SHARED_PREFERENCES_KEY:Ljava/lang/String; = "com.honeyspace.data.prefs"

.field public static final KEY_REMOVE_PAIR_APPS_LIST:Ljava/lang/String; = "remove_pair_apps_list"

.field public static final MSG_NOT_SUPPORT_FINDER_SEARCH:Ljava/lang/String; = "Not support Finder Search"

.field public static final REFRESH_ALL:I = 0x0

.field public static final REFRESH_ICON_AND_LABEL:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/constants/HoneySpaceConstants$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/constants/HoneySpaceConstants$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/constants/HoneySpaceConstants;->Companion:Lcom/honeyspace/common/constants/HoneySpaceConstants$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
