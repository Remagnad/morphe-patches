.class Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mCurrentLanguageCode:Ljava/lang/String;

.field private mEditorContentType:I

.field private mEditorImeOptions:I

.field private mEditorInputType:I

.field private mEditorMimeType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mEditorPackageName:Ljava/lang/String;

.field private mEditorPrivateOptions:Ljava/lang/String;

.field private mInputBindingUid:I

.field private mInputConnectionIndex:I

.field private mInputRange:I

.field private mInputType:I

.field private mIsCoverDisplayMode:Z

.field private mIsDexDesktopDisplay:Z

.field private mIsDexMode:Z

.field private mIsDexPhoneDisplay:Z

.field private mIsDexStandaloneMode:Z

.field private mIsKnoxMode:Z

.field private mMetaDataFlags:I

.field private mSelectedLanguagesCode:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mThemeType:I

.field private final mToken:I

.field private mViewExpandStatus:Ljava/lang/String;

.field private mViewType:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorContentType:I

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mToken:I

    return-void
.end method

.method public static synthetic access$000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mToken:I

    return p0
.end method

.method public static synthetic access$100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexMode:Z

    return p0
.end method

.method public static synthetic access$1000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mViewType:I

    return p0
.end method

.method public static synthetic access$1100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputRange:I

    return p0
.end method

.method public static synthetic access$1200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$1300(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorInputType:I

    return p0
.end method

.method public static synthetic access$1400(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorImeOptions:I

    return p0
.end method

.method public static synthetic access$1500(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorPrivateOptions:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$1600(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorMimeType:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic access$1700(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mSelectedLanguagesCode:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic access$1800(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorContentType:I

    return p0
.end method

.method public static synthetic access$1900(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputBindingUid:I

    return p0
.end method

.method public static synthetic access$200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexPhoneDisplay:Z

    return p0
.end method

.method public static synthetic access$2000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mMetaDataFlags:I

    return p0
.end method

.method public static synthetic access$2100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputConnectionIndex:I

    return p0
.end method

.method public static synthetic access$2200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mViewExpandStatus:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexDesktopDisplay:Z

    return p0
.end method

.method public static synthetic access$400(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexStandaloneMode:Z

    return p0
.end method

.method public static synthetic access$500(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsKnoxMode:Z

    return p0
.end method

.method public static synthetic access$600(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsCoverDisplayMode:Z

    return p0
.end method

.method public static synthetic access$700(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mCurrentLanguageCode:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$800(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mThemeType:I

    return p0
.end method

.method public static synthetic access$900(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputType:I

    return p0
.end method


# virtual methods
.method public build()Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;
    .locals 2

    new-instance v0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;-><init>(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$1;)V

    return-object v0
.end method

.method public setCoverDisplayMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsCoverDisplayMode:Z

    return-object p0
.end method

.method public setCurrentLanguageCode(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mCurrentLanguageCode:Ljava/lang/String;

    return-object p0
.end method

.method public setDexDesktopDisplay(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexDesktopDisplay:Z

    return-object p0
.end method

.method public setDexMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexMode:Z

    return-object p0
.end method

.method public setDexPhoneDisplay(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexPhoneDisplay:Z

    return-object p0
.end method

.method public setDexStandAloneMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsDexStandaloneMode:Z

    return-object p0
.end method

.method public setEditorContentType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorContentType:I

    return-object p0
.end method

.method public setEditorImeOptions(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorImeOptions:I

    return-object p0
.end method

.method public setEditorInputType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorInputType:I

    return-object p0
.end method

.method public setEditorMimeType(Ljava/util/List;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorMimeType:Ljava/util/List;

    return-object p0
.end method

.method public setEditorPackageName(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public setEditorPrivateImeOptions(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mEditorPrivateOptions:Ljava/lang/String;

    return-object p0
.end method

.method public setInputBindingUid(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputBindingUid:I

    return-object p0
.end method

.method public setInputConnectionIndex(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputConnectionIndex:I

    return-object p0
.end method

.method public setInputRange(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputRange:I

    return-object p0
.end method

.method public setInputType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mInputType:I

    return-object p0
.end method

.method public setKnoxMode(Z)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mIsKnoxMode:Z

    return-object p0
.end method

.method public setMetaDataFlags(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mMetaDataFlags:I

    return-object p0
.end method

.method public setSelectedLanguagesCode(Ljava/util/List;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mSelectedLanguagesCode:Ljava/util/List;

    return-object p0
.end method

.method public setThemeStyle(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mThemeType:I

    return-object p0
.end method

.method public setViewExpandStatus(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mViewExpandStatus:Ljava/lang/String;

    return-object p0
.end method

.method public setViewType(I)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->mViewType:I

    return-object p0
.end method
