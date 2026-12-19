.class public final Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final DEFAULT_EDITOR_IME_OPTION:I = 0x0

.field private static final DEFAULT_EDITOR_INPUT_TYPE:I = 0x0

.field private static final DEFAULT_INPUT_RANGE:I = 0x0

.field private static final DEFAULT_INPUT_TYPE:I = 0x0

.field private static final DEFAULT_LANGUAGE_CODE:Ljava/lang/String; = "en"

.field private static final DEFAULT_THEME:I = 0x1

.field private static final DEFAULT_VIEW_EXPAND_STATUS:Ljava/lang/String; = "disable"

.field private static final DEFAULT_VIEW_TYPE:I = 0x0

.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final LOG_TAG:Ljava/lang/String; = "HoneyBoardConfigCompat"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getArrayList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "item"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "getArrayList : item = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .locals 2

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "getBoolean : item = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p2
.end method

.method public static getConfiguration(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;
    .locals 4

    invoke-static {p0}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->makeJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "token"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v0

    const-string v2, "version"

    const-string v3, "1.0"

    invoke-static {p0, v2, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    const-string v2, "system_config"

    invoke-static {p0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "board_config"

    invoke-static {p0, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    new-instance v3, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    invoke-direct {v3, v0}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;-><init>(I)V

    const-string v0, "dex_mode"

    invoke-static {v2, v0, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v3, v0}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setDexMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v3, "dex_phone_display"

    invoke-static {v2, v3, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setDexPhoneDisplay(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v3, "dex_desktop_display"

    invoke-static {v2, v3, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setDexDesktopDisplay(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v3, "dex_standalone_mode"

    invoke-static {v2, v3, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setDexStandAloneMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v3, "knox_mode"

    invoke-static {v2, v3, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setKnoxMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v3, "cover_display_mode"

    invoke-static {v2, v3, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setCoverDisplayMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "theme_style"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setThemeStyle(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "current_language_code"

    const-string v3, "en"

    invoke-static {p0, v2, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setCurrentLanguageCode(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "input_main_type"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setInputType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "view_type"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setViewType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "range_type"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setInputRange(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_package_name"

    const-string v3, ""

    invoke-static {p0, v2, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorPackageName(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_option_input_type"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorInputType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_option_ime_options"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorImeOptions(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_option_private_ime_options"

    invoke-static {p0, v2, v3}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorPrivateImeOptions(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_option_mime_types"

    invoke-static {p0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getArrayList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorMimeType(Ljava/util/List;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "selected_languages_code"

    invoke-static {p0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getArrayList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setSelectedLanguagesCode(Ljava/util/List;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "editor_content_type"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setEditorContentType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "input_binding_uid"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setInputBindingUid(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "meta_data_flags"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setMetaDataFlags(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v2, "ic_index"

    invoke-static {p0, v2, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setInputConnectionIndex(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object v0

    const-string v1, "view_expand_status"

    const-string v2, "disable"

    invoke-static {p0, v1, v2}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->setViewExpandStatus(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->build()Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private static getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I
    .locals 2

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "getInt : item = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p2
.end method

.method private static getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "getJSONObject : item = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_0

    return-object p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "getString : item = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object p2
.end method

.method private static makeJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "makeJSONObject : configString = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method
