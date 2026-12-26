.class public final Lorg/citra/citra_emu/activities/EmulationActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/citra/citra_emu/activities/EmulationActivity$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lorg/citra/citra_emu/activities/EmulationActivity$Companion;

.field private static instance:Lorg/citra/citra_emu/activities/EmulationActivity;


# instance fields
.field private binding:Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;

.field private final emulationViewModel$delegate:Lkotlin/Lazy;

.field private hotkeyUtility:Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

.field private isActivityRecreated:Z

.field private isEmulationReady:Z

.field private isEmulationRunning:Z

.field private isRotationBlocked:Z

.field private final onShutdown:Ljava/lang/Runnable;

.field private final openAmiiboFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

.field private final openImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

.field private screenAdjustmentUtil:Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;

.field public secondaryDisplayManager:Lorg/citra/citra_emu/display/SecondaryDisplay;

.field private final settingsViewModel$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$KyPzu61B2spEx-o6j8-9_0z0z9A(Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-static {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->openImageLauncher$lambda$7(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Rva5e1qGjoSSxEk2GGnYw4ysvN4(Lorg/citra/citra_emu/activities/EmulationActivity;Landroid/content/Intent;)V
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lorg/citra/citra_emu/activities/EmulationActivity;->openAmiiboFileLauncher$lambda$6(Lorg/citra/citra_emu/activities/EmulationActivity;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qjfWh0mkTdHgugZ7M-ZbgitPaMk(Lorg/citra/citra_emu/activities/EmulationActivity;)V
    .locals 0

    .line 0
    invoke-static {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->onShutdown$lambda$0(Lorg/citra/citra_emu/activities/EmulationActivity;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/citra/citra_emu/activities/EmulationActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/citra/citra_emu/activities/EmulationActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/citra/citra_emu/activities/EmulationActivity;->Companion:Lorg/citra/citra_emu/activities/EmulationActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 63
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 79
    new-instance v0, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$1;

    invoke-direct {v0, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    .line 83
    new-instance v1, Landroidx/lifecycle/ViewModelLazy;

    const-class v2, Lorg/citra/citra_emu/viewmodel/EmulationViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 85
    new-instance v3, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$2;

    invoke-direct {v3, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    .line 87
    new-instance v4, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$3;

    const/4 v5, 0x0

    invoke-direct {v4, v5, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    .line 83
    invoke-direct {v1, v2, v3, v0, v4}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 67
    iput-object v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->emulationViewModel$delegate:Lkotlin/Lazy;

    .line 79
    new-instance v0, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$4;

    invoke-direct {v0, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$4;-><init>(Landroidx/activity/ComponentActivity;)V

    .line 83
    new-instance v1, Landroidx/lifecycle/ViewModelLazy;

    const-class v2, Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 85
    new-instance v3, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$5;

    invoke-direct {v3, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$5;-><init>(Landroidx/activity/ComponentActivity;)V

    .line 87
    new-instance v4, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$6;

    invoke-direct {v4, v5, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$special$$inlined$viewModels$default$6;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    .line 83
    invoke-direct {v1, v2, v3, v0, v4}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 68
    iput-object v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->settingsViewModel$delegate:Lkotlin/Lazy;

    .line 75
    new-instance v0, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda0;-><init>(Lorg/citra/citra_emu/activities/EmulationActivity;)V

    iput-object v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->onShutdown:Ljava/lang/Runnable;

    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    .line 618
    new-instance v0, Lorg/citra/citra_emu/contracts/OpenFileResultContract;

    invoke-direct {v0}, Lorg/citra/citra_emu/contracts/OpenFileResultContract;-><init>()V

    new-instance v1, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda1;-><init>(Lorg/citra/citra_emu/activities/EmulationActivity;)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->openAmiiboFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 635
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia;-><init>()V

    new-instance v1, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/citra/citra_emu/activities/EmulationActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->openImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lorg/citra/citra_emu/activities/EmulationActivity;
    .locals 1

    .line 63
    sget-object v0, Lorg/citra/citra_emu/activities/EmulationActivity;->instance:Lorg/citra/citra_emu/activities/EmulationActivity;

    return-object v0
.end method

.method public static final synthetic access$isEmulationRunning$p(Lorg/citra/citra_emu/activities/EmulationActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationRunning:Z

    return p0
.end method

.method private final applyOrientationSettings()V
    .locals 1

    .line 344
    sget-object v0, Lorg/citra/citra_emu/features/settings/model/IntSetting;->ORIENTATION_OPTION:Lorg/citra/citra_emu/features/settings/model/IntSetting;

    invoke-virtual {v0}, Lorg/citra/citra_emu/features/settings/model/IntSetting;->getInt()I

    move-result v0

    .line 345
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->screenAdjustmentUtil:Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;

    if-nez p0, :cond_0

    const-string p0, "screenAdjustmentUtil"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0, v0}, Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;->changeActivityOrientation(I)V

    return-void
.end method

.method private final enableFullscreenImmersive()V
    .locals 3

    .line 323
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 326
    sget-object v1, Lorg/citra/citra_emu/features/settings/model/BooleanSetting;->EXPAND_TO_CUTOUT_AREA:Lorg/citra/citra_emu/features/settings/model/BooleanSetting;

    invoke-virtual {v1}, Lorg/citra/citra_emu/features/settings/model/BooleanSetting;->getBoolean()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    .line 325
    :goto_0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 332
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 334
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 336
    new-instance v0, Landroidx/core/view/WindowInsetsControllerCompat;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroidx/core/view/WindowInsetsControllerCompat;-><init>(Landroid/view/Window;Landroid/view/View;)V

    .line 337
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result p0

    invoke-virtual {v0, p0}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    .line 338
    invoke-virtual {v0, v2}, Landroidx/core/view/WindowInsetsControllerCompat;->setSystemBarsBehavior(I)V

    return-void
.end method

.method private final ensureUserDirectoryReady()Z
    .locals 4

    .line 95
    invoke-static {}, Lorg/citra/citra_emu/utils/DirectoryInitialization;->areCitraDirectoriesReady()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 96
    :cond_0
    sget-object v0, Lorg/citra/citra_emu/utils/CitraDirectoryUtils;->INSTANCE:Lorg/citra/citra_emu/utils/CitraDirectoryUtils;

    invoke-virtual {v0}, Lorg/citra/citra_emu/utils/CitraDirectoryUtils;->attemptAutomaticUpdateDirectory()V

    .line 97
    invoke-virtual {v0}, Lorg/citra/citra_emu/utils/CitraDirectoryUtils;->needToUpdateManually()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    .line 98
    :cond_1
    sget-object v0, Lorg/citra/citra_emu/utils/PermissionsHandler;->INSTANCE:Lorg/citra/citra_emu/utils/PermissionsHandler;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "getApplicationContext(...)"

    invoke-static {p0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lorg/citra/citra_emu/utils/PermissionsHandler;->hasWriteAccess(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    .line 99
    :cond_2
    invoke-static {}, Lorg/citra/citra_emu/utils/DirectoryInitialization;->start()Lorg/citra/citra_emu/utils/DirectoryInitialization$DirectoryInitializationState;

    move-result-object p0

    .line 100
    sget-object v0, Lorg/citra/citra_emu/utils/DirectoryInitialization$DirectoryInitializationState;->CITRA_DIRECTORIES_INITIALIZED:Lorg/citra/citra_emu/utils/DirectoryInitialization$DirectoryInitializationState;

    if-ne p0, v0, :cond_3

    return v1

    :cond_3
    return v2
.end method

.method private final getEmulationFragment()Lorg/citra/citra_emu/fragments/EmulationFragment;
    .locals 1

    .line 86
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const v0, 0x7f090120

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type androidx.navigation.fragment.NavHostFragment"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/navigation/fragment/NavHostFragment;

    .line 87
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p0

    const-string v0, "getFragments(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type org.citra.citra_emu.fragments.EmulationFragment"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lorg/citra/citra_emu/fragments/EmulationFragment;

    return-object p0
.end method

.method private final getEmulationViewModel()Lorg/citra/citra_emu/viewmodel/EmulationViewModel;
    .locals 0

    .line 67
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->emulationViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/citra/citra_emu/viewmodel/EmulationViewModel;

    return-object p0
.end method

.method private final getPreferences()Landroid/content/SharedPreferences;
    .locals 1

    .line 65
    sget-object p0, Lorg/citra/citra_emu/CitraApplication;->Companion:Lorg/citra/citra_emu/CitraApplication$Companion;

    invoke-virtual {p0}, Lorg/citra/citra_emu/CitraApplication$Companion;->getAppContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "getDefaultSharedPreferences(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final onAmiiboSelected(Ljava/lang/String;)V
    .locals 7

    .line 388
    sget-object v0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v0, p1}, Lorg/citra/citra_emu/NativeLibrary;->loadAmiibo(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 390
    sget-object v0, Lorg/citra/citra_emu/utils/Log;->INSTANCE:Lorg/citra/citra_emu/utils/Log;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[EmulationActivity] Failed to load Amiibo file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/citra/citra_emu/utils/Log;->error(Ljava/lang/String;)V

    .line 391
    sget-object v1, Lorg/citra/citra_emu/fragments/MessageDialogFragment;->Companion:Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const v2, 0x7f120025

    const v3, 0x7f120026

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;->newInstance$default(Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;IIIILjava/lang/Object;)Lorg/citra/citra_emu/fragments/MessageDialogFragment;

    move-result-object p1

    .line 394
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "MessageDialogFragment"

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final onShutdown$lambda$0(Lorg/citra/citra_emu/activities/EmulationActivity;)V
    .locals 3

    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "launched_from_shortcut"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    return-void

    .line 79
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private static final openAmiiboFileLauncher$lambda$6(Lorg/citra/citra_emu/activities/EmulationActivity;Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    .line 620
    :cond_0
    sget-object v0, Lorg/citra/citra_emu/utils/FileBrowserHelper;->INSTANCE:Lorg/citra/citra_emu/utils/FileBrowserHelper;

    .line 622
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 623
    const-string v2, "bin"

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 620
    invoke-virtual {v0, p1, v1, v2}, Lorg/citra/citra_emu/utils/FileBrowserHelper;->getSelectedFiles(Landroid/content/Intent;Landroid/content/Context;Ljava/util/List;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 625
    :cond_1
    sget-object v0, Lorg/citra/citra_emu/utils/BuildUtil;->INSTANCE:Lorg/citra/citra_emu/utils/BuildUtil;

    invoke-virtual {v0}, Lorg/citra/citra_emu/utils/BuildUtil;->isGooglePlayBuild()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 626
    aget-object p1, p1, v1

    invoke-direct {p0, p1}, Lorg/citra/citra_emu/activities/EmulationActivity;->onAmiiboSelected(Ljava/lang/String;)V

    return-void

    .line 628
    :cond_2
    aget-object p1, p1, v1

    .line 29
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 629
    invoke-static {p1}, Lorg/citra/citra_emu/NativeLibrary;->getNativePath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 630
    invoke-direct {p0, p1}, Lorg/citra/citra_emu/activities/EmulationActivity;->onAmiiboSelected(Ljava/lang/String;)V

    return-void
.end method

.method private static final openImageLauncher$lambda$7(Landroid/net/Uri;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 640
    :cond_0
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lorg/citra/citra_emu/camera/StillImageCameraHelper;->onFilePickerResult(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final addNetPlayMessages(ILjava/lang/String;)V
    .locals 0

    const-string p0, "msg"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 319
    sget-object p0, Lorg/citra/citra_emu/utils/NetPlayManager;->INSTANCE:Lorg/citra/citra_emu/utils/NetPlayManager;

    invoke-virtual {p0, p1, p2}, Lorg/citra/citra_emu/utils/NetPlayManager;->addNetPlayMessage(ILjava/lang/String;)V

    return-void
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 23

    move-object/from16 v0, p1

    const-string v1, "event"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 400
    sget-object v1, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v1}, Lorg/citra/citra_emu/NativeLibrary;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 401
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getSource()I

    move-result v1

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_1e

    .line 402
    invoke-direct/range {p0 .. p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getEmulationFragment()Lorg/citra/citra_emu/fragments/EmulationFragment;

    move-result-object v1

    invoke-virtual {v1}, Lorg/citra/citra_emu/fragments/EmulationFragment;->isDrawerOpen()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_9

    .line 408
    :cond_0
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    return v3

    .line 411
    :cond_1
    invoke-virtual {v0}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v1

    .line 412
    invoke-virtual {v1}, Landroid/view/InputDevice;->getMotionRanges()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x2

    .line 413
    new-array v5, v4, [F

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput v7, v5, v6

    aput v7, v5, v3

    .line 414
    new-array v8, v4, [F

    aput v7, v8, v6

    aput v7, v8, v3

    .line 415
    new-array v4, v4, [F

    aput v7, v4, v6

    aput v7, v4, v3

    .line 424
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v9, v6

    move v10, v9

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    move/from16 v16, v7

    move v7, v15

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    move/from16 v18, v3

    if-eqz v17, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/view/InputDevice$MotionRange;

    .line 425
    invoke-virtual/range {v17 .. v17}, Landroid/view/InputDevice$MotionRange;->getAxis()I

    move-result v3

    .line 426
    invoke-virtual {v0, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v6

    .line 427
    sget-object v0, Lorg/citra/citra_emu/utils/ControllerMappingHelper;->INSTANCE:Lorg/citra/citra_emu/utils/ControllerMappingHelper;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v3, v6}, Lorg/citra/citra_emu/utils/ControllerMappingHelper;->scaleAxis(Landroid/view/InputDevice;IF)F

    move-result v0

    .line 429
    invoke-direct/range {p0 .. p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v6

    move/from16 v19, v0

    sget-object v0, Lorg/citra/citra_emu/features/settings/model/view/InputBindingSetting;->Companion:Lorg/citra/citra_emu/features/settings/model/view/InputBindingSetting$Companion;

    move-object/from16 v20, v1

    invoke-virtual {v0, v3}, Lorg/citra/citra_emu/features/settings/model/view/InputBindingSetting$Companion;->getInputAxisButtonKey(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v21, v2

    const/4 v2, -0x1

    invoke-interface {v6, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 431
    invoke-direct/range {p0 .. p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v6

    move-object/from16 v22, v4

    invoke-virtual {v0, v3}, Lorg/citra/citra_emu/features/settings/model/view/InputBindingSetting$Companion;->getInputAxisOrientationKey(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 432
    invoke-direct/range {p0 .. p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v6

    .line 433
    invoke-virtual {v0, v3}, Lorg/citra/citra_emu/features/settings/model/view/InputBindingSetting$Companion;->getInputAxisInvertedKey(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 432
    invoke-interface {v6, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eq v1, v2, :cond_10

    if-ne v4, v2, :cond_2

    goto/16 :goto_6

    :cond_2
    cmpl-float v2, v19, v16

    if-lez v2, :cond_3

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v2, v19, v2

    if-ltz v2, :cond_4

    :cond_3
    cmpg-float v2, v19, v16

    if-gez v2, :cond_5

    const v2, -0x42333333    # -0.1f

    cmpl-float v2, v19, v2

    if-lez v2, :cond_5

    :cond_4
    move/from16 v2, v16

    goto :goto_1

    :cond_5
    move/from16 v2, v19

    :goto_1
    if-eqz v0, :cond_6

    neg-float v2, v2

    :cond_6
    const/16 v0, 0x2c3

    if-eq v1, v0, :cond_11

    const/16 v0, 0x2c4

    if-eq v1, v0, :cond_e

    const/16 v0, 0x2c9

    if-eq v1, v0, :cond_d

    const/16 v0, 0x2ce

    if-eq v1, v0, :cond_c

    const/16 v0, 0x30c

    if-eq v1, v0, :cond_b

    const/16 v0, 0x305

    if-eq v1, v0, :cond_9

    const/16 v0, 0x306

    if-eq v1, v0, :cond_7

    goto :goto_6

    :cond_7
    cmpg-float v0, v2, v16

    if-nez v0, :cond_8

    move/from16 v0, v18

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    :goto_2
    xor-int/lit8 v12, v0, 0x1

    move-object/from16 v0, p1

    move/from16 v3, v18

    move v11, v3

    :goto_3
    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v4, v22

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_9
    cmpg-float v0, v2, v16

    if-nez v0, :cond_a

    move/from16 v0, v18

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    :goto_4
    xor-int/lit8 v10, v0, 0x1

    move-object/from16 v0, p1

    move/from16 v3, v18

    move v9, v3

    goto :goto_3

    .line 456
    :cond_b
    aput v2, v22, v4

    goto :goto_6

    .line 452
    :cond_c
    aput v2, v8, v4

    goto :goto_6

    .line 448
    :cond_d
    aput v2, v5, v4

    goto :goto_6

    :cond_e
    cmpg-float v0, v2, v16

    if-nez v0, :cond_f

    move/from16 v0, v18

    goto :goto_5

    :cond_f
    const/4 v0, 0x0

    :goto_5
    xor-int/lit8 v0, v0, 0x1

    move v7, v0

    move/from16 v15, v18

    :cond_10
    :goto_6
    move-object/from16 v0, p1

    move/from16 v3, v18

    goto :goto_3

    :cond_11
    cmpg-float v0, v2, v16

    if-nez v0, :cond_12

    move/from16 v0, v18

    goto :goto_7

    :cond_12
    const/4 v0, 0x0

    :goto_7
    xor-int/lit8 v14, v0, 0x1

    move-object/from16 v0, p1

    move/from16 v3, v18

    move v13, v3

    goto :goto_3

    :cond_13
    move-object/from16 v20, v1

    move-object/from16 v22, v4

    .line 482
    sget-object v0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    .line 483
    invoke-virtual/range {v20 .. v20}, Landroid/view/InputDevice;->getDescriptor()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getDescriptor(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v17, 0x0

    .line 485
    aget v3, v5, v17

    .line 486
    aget v4, v5, v18

    const/16 v5, 0x2c9

    .line 482
    invoke-virtual {v0, v1, v5, v3, v4}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadMoveEvent(Ljava/lang/String;IFF)Z

    .line 489
    invoke-virtual/range {v20 .. v20}, Landroid/view/InputDevice;->getDescriptor()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 491
    aget v2, v8, v17

    .line 492
    aget v3, v8, v18

    const/16 v4, 0x2ce

    .line 488
    invoke-virtual {v0, v1, v4, v2, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadMoveEvent(Ljava/lang/String;IFF)Z

    .line 496
    const-string v1, "Touchscreen"

    if-eqz v9, :cond_14

    const/16 v2, 0x305

    .line 497
    invoke-virtual {v0, v1, v2, v10}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    :cond_14
    if-eqz v11, :cond_15

    const/16 v2, 0x306

    .line 508
    invoke-virtual {v0, v1, v2, v12}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    :cond_15
    if-eqz v13, :cond_16

    const/16 v2, 0x2c3

    .line 519
    invoke-virtual {v0, v1, v2, v14}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    :cond_16
    if-eqz v15, :cond_17

    const/16 v2, 0x2c4

    .line 530
    invoke-virtual {v0, v1, v2, v7}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    :cond_17
    const/4 v3, 0x0

    .line 542
    aget v2, v22, v3

    cmpg-float v2, v2, v16

    const/16 v4, 0x2c8

    const/16 v5, 0x2c7

    if-nez v2, :cond_18

    .line 543
    invoke-virtual {v0, v1, v5, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 548
    invoke-virtual {v0, v1, v4, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 554
    :cond_18
    aget v2, v22, v3

    cmpg-float v2, v2, v16

    if-gez v2, :cond_19

    move/from16 v2, v18

    .line 555
    invoke-virtual {v0, v1, v5, v2}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 560
    invoke-virtual {v0, v1, v4, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    goto :goto_8

    :cond_19
    move/from16 v2, v18

    .line 566
    :goto_8
    aget v6, v22, v3

    cmpl-float v6, v6, v16

    if-lez v6, :cond_1a

    .line 567
    invoke-virtual {v0, v1, v5, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 572
    invoke-virtual {v0, v1, v4, v2}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 578
    :cond_1a
    aget v4, v22, v2

    cmpg-float v4, v4, v16

    const/16 v5, 0x2c6

    const/16 v6, 0x2c5

    if-nez v4, :cond_1b

    .line 579
    invoke-virtual {v0, v1, v6, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 584
    invoke-virtual {v0, v1, v5, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 590
    :cond_1b
    aget v4, v22, v2

    cmpg-float v4, v4, v16

    if-gez v4, :cond_1c

    .line 591
    invoke-virtual {v0, v1, v6, v2}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 596
    invoke-virtual {v0, v1, v5, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 602
    :cond_1c
    aget v4, v22, v2

    cmpl-float v4, v4, v16

    if-lez v4, :cond_1d

    .line 603
    invoke-virtual {v0, v1, v6, v3}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    .line 608
    invoke-virtual {v0, v1, v5, v2}, Lorg/citra/citra_emu/NativeLibrary;->onGamePadEvent(Ljava/lang/String;II)Z

    :cond_1d
    return v2

    .line 404
    :cond_1e
    :goto_9
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    sget-object v0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v0}, Lorg/citra/citra_emu/NativeLibrary;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 357
    :cond_0
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getEmulationFragment()Lorg/citra/citra_emu/fragments/EmulationFragment;

    move-result-object v0

    invoke-virtual {v0}, Lorg/citra/citra_emu/fragments/EmulationFragment;->isDrawerOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 358
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 361
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "hotkeyUtility"

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_2

    return v1

    .line 378
    :cond_2
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->hotkeyUtility:Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

    if-nez p0, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v3, p0

    :goto_0
    invoke-virtual {v3, p1}, Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;->handleKeyRelease(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 367
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    .line 369
    iget-object v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->hotkeyUtility:Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

    if-nez v0, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_5
    invoke-virtual {v0}, Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;->getHotkeyIsPressed()Z

    move-result v0

    if-nez v0, :cond_6

    .line 370
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    return v2

    .line 374
    :cond_6
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->hotkeyUtility:Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

    if-nez p0, :cond_7

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v3, p0

    :goto_1
    invoke-virtual {v3, p1}, Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;->handleKeyPress(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final displayMultiplayerDialog()V
    .locals 1

    .line 314
    new-instance v0, Lorg/citra/citra_emu/dialogs/NetPlayDialog;

    invoke-direct {v0, p0}, Lorg/citra/citra_emu/dialogs/NetPlayDialog;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public final getOpenAmiiboFileLauncher()Landroidx/activity/result/ActivityResultLauncher;
    .locals 0

    .line 617
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->openAmiiboFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-object p0
.end method

.method public final getOpenImageLauncher()Landroidx/activity/result/ActivityResultLauncher;
    .locals 0

    .line 634
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->openImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-object p0
.end method

.method public final getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;
    .locals 0

    .line 73
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->secondaryDisplayManager:Lorg/citra/citra_emu/display/SecondaryDisplay;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "secondaryDisplayManager"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getSettingsViewModel()Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->settingsViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;

    return-object p0
.end method

.method public final isActivityRecreated()Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isActivityRecreated:Z

    return p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x1

    .line 104
    invoke-virtual {p0, v0}, Landroid/app/Activity;->requestWindowFeature(I)Z

    .line 106
    sget-object v1, Lorg/citra/citra_emu/utils/RefreshRateUtil;->INSTANCE:Lorg/citra/citra_emu/utils/RefreshRateUtil;

    invoke-virtual {v1, p0, v0}, Lorg/citra/citra_emu/utils/RefreshRateUtil;->enforceRefreshRate(Landroid/app/Activity;Z)V

    .line 108
    sget-object v1, Lorg/citra/citra_emu/utils/ThemeUtil;->INSTANCE:Lorg/citra/citra_emu/utils/ThemeUtil;

    invoke-virtual {v1, p0}, Lorg/citra/citra_emu/utils/ThemeUtil;->setTheme(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 110
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->ensureUserDirectoryReady()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 111
    invoke-super {p0, v2}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 112
    new-instance p1, Lorg/citra/citra_emu/display/SecondaryDisplay;

    invoke-direct {p1, p0}, Lorg/citra/citra_emu/display/SecondaryDisplay;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lorg/citra/citra_emu/activities/EmulationActivity;->setSecondaryDisplayManager(Lorg/citra/citra_emu/display/SecondaryDisplay;)V

    .line 114
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lorg/citra/citra_emu/ui/main/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x10008000

    .line 115
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 113
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 118
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 122
    :cond_0
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSettingsViewModel()Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;->getSettings()Lorg/citra/citra_emu/features/settings/model/Settings;

    move-result-object v1

    invoke-static {v1, v2, v0, v2}, Lorg/citra/citra_emu/features/settings/model/Settings;->loadSettings$default(Lorg/citra/citra_emu/features/settings/model/Settings;Lorg/citra/citra_emu/features/settings/ui/SettingsActivityView;ILjava/lang/Object;)V

    .line 124
    new-instance v1, Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    const-string v4, "getWindowManager(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSettingsViewModel()Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;

    move-result-object v4

    invoke-virtual {v4}, Lorg/citra/citra_emu/features/settings/model/SettingsViewModel;->getSettings()Lorg/citra/citra_emu/features/settings/model/Settings;

    move-result-object v4

    invoke-direct {v1, p0, v3, v4}, Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;-><init>(Landroid/content/Context;Landroid/view/WindowManager;Lorg/citra/citra_emu/features/settings/model/Settings;)V

    iput-object v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->screenAdjustmentUtil:Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;

    .line 128
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    const/16 v1, 0xe

    .line 129
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 131
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 133
    sget-object v1, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v1}, Lorg/citra/citra_emu/NativeLibrary;->initMultiplayer()V

    .line 135
    new-instance v3, Lorg/citra/citra_emu/display/SecondaryDisplay;

    invoke-direct {v3, p0}, Lorg/citra/citra_emu/display/SecondaryDisplay;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v3}, Lorg/citra/citra_emu/activities/EmulationActivity;->setSecondaryDisplayManager(Lorg/citra/citra_emu/display/SecondaryDisplay;)V

    .line 136
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;

    move-result-object v3

    invoke-virtual {v3}, Lorg/citra/citra_emu/display/SecondaryDisplay;->updateDisplay()V

    .line 138
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-static {v3}, Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;->inflate(Landroid/view/LayoutInflater;)Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;

    move-result-object v3

    iput-object v3, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->binding:Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;

    .line 139
    new-instance v3, Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

    iget-object v4, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->screenAdjustmentUtil:Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;

    if-nez v4, :cond_1

    const-string v4, "screenAdjustmentUtil"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_1
    invoke-direct {v3, v4, p0}, Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;-><init>(Lorg/citra/citra_emu/display/ScreenAdjustmentUtil;Landroid/content/Context;)V

    iput-object v3, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->hotkeyUtility:Lorg/citra/citra_emu/features/hotkeys/HotkeyUtility;

    .line 140
    iget-object v3, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->binding:Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;

    if-nez v3, :cond_2

    const-string v3, "binding"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    invoke-virtual {v2}, Lorg/citra/citra_emu/databinding/ActivityEmulationBinding;->getRoot()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    .line 143
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    const v3, 0x7f090120

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type androidx.navigation.fragment.NavHostFragment"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroidx/navigation/fragment/NavHostFragment;

    .line 144
    invoke-virtual {v2}, Landroidx/navigation/fragment/NavHostFragment;->getNavController()Landroidx/navigation/NavController;

    move-result-object v2

    .line 145
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    const v4, 0x7f100001

    invoke-virtual {v2, v4, v3}, Landroidx/navigation/NavController;->setGraph(ILandroid/os/Bundle;)V

    if-eqz p1, :cond_3

    move p1, v0

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    .line 147
    :goto_1
    iput-boolean p1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isActivityRecreated:Z

    .line 150
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->enableFullscreenImmersive()V

    .line 154
    sget-object p1, Lorg/citra/citra_emu/utils/EmulationMenuSettings;->INSTANCE:Lorg/citra/citra_emu/utils/EmulationMenuSettings;

    invoke-virtual {p1}, Lorg/citra/citra_emu/utils/EmulationMenuSettings;->getSwapScreens()Z

    move-result p1

    .line 155
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    .line 153
    invoke-virtual {v1, p1, v2}, Lorg/citra/citra_emu/NativeLibrary;->swapScreens(ZI)V

    .line 158
    sget-object p1, Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;->INSTANCE:Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;

    iget-object v2, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->onShutdown:Ljava/lang/Runnable;

    invoke-virtual {p1, v2}, Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;->addShutdownHook(Ljava/lang/Runnable;)V

    .line 160
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationRunning:Z

    .line 161
    sput-object p0, Lorg/citra/citra_emu/activities/EmulationActivity;->instance:Lorg/citra/citra_emu/activities/EmulationActivity;

    .line 164
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 165
    const-string p1, "game"

    const-class v0, Lorg/citra/citra_emu/model/Game;

    invoke-static {p0, p1, v0}, Landroidx/core/os/BundleCompat;->getParcelable(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/citra/citra_emu/model/Game;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_4

    goto :goto_2

    .line 175
    :cond_4
    invoke-virtual {p0}, Lorg/citra/citra_emu/model/Game;->getTitleId()J

    move-result-wide p0

    invoke-virtual {v1, p0, p1}, Lorg/citra/citra_emu/NativeLibrary;->playTimeManagerStart(J)V

    return-void

    .line 167
    :cond_5
    :goto_2
    :try_start_1
    sget-object p0, Lorg/citra/citra_emu/utils/Log;->INSTANCE:Lorg/citra/citra_emu/utils/Log;

    const-string p1, "[EmulationActivity] Missing game data in intent extras"

    invoke-virtual {p0, p1}, Lorg/citra/citra_emu/utils/Log;->error(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 171
    sget-object p1, Lorg/citra/citra_emu/utils/Log;->INSTANCE:Lorg/citra/citra_emu/utils/Log;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[EmulationActivity] Failed to retrieve game data: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/citra/citra_emu/utils/Log;->error(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 251
    sget-object v0, Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;->INSTANCE:Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;

    iget-object v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->onShutdown:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lorg/citra/citra_emu/utils/EmulationLifecycleUtil;->removeHook(Ljava/lang/Runnable;)V

    .line 252
    sget-object v0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v0}, Lorg/citra/citra_emu/NativeLibrary;->playTimeManagerStop()V

    const/4 v0, 0x0

    .line 253
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationRunning:Z

    const/4 v0, 0x0

    .line 254
    sput-object v0, Lorg/citra/citra_emu/activities/EmulationActivity;->instance:Lorg/citra/citra_emu/activities/EmulationActivity;

    .line 255
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;

    move-result-object v0

    invoke-virtual {v0}, Lorg/citra/citra_emu/display/SecondaryDisplay;->releasePresentation()V

    .line 256
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;

    move-result-object v0

    invoke-virtual {v0}, Lorg/citra/citra_emu/display/SecondaryDisplay;->releaseVD()V

    .line 258
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public final onEmulationStarted()V
    .locals 3

    .line 300
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getEmulationViewModel()Lorg/citra/citra_emu/viewmodel/EmulationViewModel;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/citra/citra_emu/viewmodel/EmulationViewModel;->setEmulationStarted(Z)V

    .line 301
    iput-boolean v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationReady:Z

    .line 302
    iget-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 303
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    .line 304
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->applyOrientationSettings()V

    .line 307
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f120165

    .line 308
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 306
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 310
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 179
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 180
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    .line 182
    sget-object v0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {v0}, Lorg/citra/citra_emu/NativeLibrary;->stopEmulation()V

    .line 183
    invoke-virtual {v0}, Lorg/citra/citra_emu/NativeLibrary;->playTimeManagerStop()V

    const/4 v1, 0x0

    .line 185
    iput-boolean v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationReady:Z

    const/4 v2, 0x1

    .line 186
    iput-boolean v2, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    const/16 v2, 0xe

    .line 187
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 188
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getEmulationViewModel()Lorg/citra/citra_emu/viewmodel/EmulationViewModel;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/citra/citra_emu/viewmodel/EmulationViewModel;->setEmulationStarted(Z)V

    .line 190
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 191
    const-string v2, "game"

    const-class v3, Lorg/citra/citra_emu/model/Game;

    invoke-static {v1, v2, v3}, Landroidx/core/os/BundleCompat;->getParcelable(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/citra/citra_emu/model/Game;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 194
    invoke-virtual {v1}, Lorg/citra/citra_emu/model/Game;->getTitleId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/citra/citra_emu/NativeLibrary;->playTimeManagerStart(J)V

    .line 198
    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const v0, 0x7f090120

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type androidx.navigation.fragment.NavHostFragment"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/navigation/fragment/NavHostFragment;

    .line 199
    invoke-virtual {p0}, Landroidx/navigation/fragment/NavHostFragment;->getNavController()Landroidx/navigation/NavController;

    move-result-object p0

    const v0, 0x7f100001

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroidx/navigation/NavController;->setGraph(ILandroid/os/Bundle;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 10

    const-string v0, "permissions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "grantResults"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x320

    const/4 v1, 0x1

    .line 266
    const-string v2, "MessageDialogFragment"

    const/4 v3, 0x0

    if-eq p1, v0, :cond_3

    const/16 v0, 0x384

    if-eq p1, v0, :cond_0

    .line 295
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void

    .line 282
    :cond_0
    aget p1, p3, v3

    if-eqz p1, :cond_1

    .line 283
    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 285
    sget-object v4, Lorg/citra/citra_emu/fragments/MessageDialogFragment;->Companion:Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const v5, 0x7f1202e7

    const v6, 0x7f1202ea

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;->newInstance$default(Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;IIIILjava/lang/Object;)Lorg/citra/citra_emu/fragments/MessageDialogFragment;

    move-result-object p1

    .line 288
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p1, p0, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 290
    :cond_1
    sget-object p0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    .line 291
    aget p1, p3, v3

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    .line 290
    :goto_0
    invoke-virtual {p0, v1}, Lorg/citra/citra_emu/NativeLibrary;->micPermissionResult(Z)V

    return-void

    .line 268
    :cond_3
    aget p1, p3, v3

    if-eqz p1, :cond_4

    .line 269
    const-string p1, "android.permission.CAMERA"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 271
    sget-object v4, Lorg/citra/citra_emu/fragments/MessageDialogFragment;->Companion:Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const v5, 0x7f120094

    const v6, 0x7f12009c

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;->newInstance$default(Lorg/citra/citra_emu/fragments/MessageDialogFragment$Companion;IIIILjava/lang/Object;)Lorg/citra/citra_emu/fragments/MessageDialogFragment;

    move-result-object p1

    .line 274
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p1, p0, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 276
    :cond_4
    sget-object p0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    .line 277
    aget p1, p3, v3

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    move v1, v3

    .line 276
    :goto_1
    invoke-virtual {p0, v1}, Lorg/citra/citra_emu/NativeLibrary;->cameraPermissionResult(Z)V

    return-void
.end method

.method public onRestart()V
    .locals 0

    .line 231
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 232
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;

    move-result-object p0

    invoke-virtual {p0}, Lorg/citra/citra_emu/display/SecondaryDisplay;->updateDisplay()V

    .line 233
    sget-object p0, Lorg/citra/citra_emu/NativeLibrary;->INSTANCE:Lorg/citra/citra_emu/NativeLibrary;

    invoke-virtual {p0}, Lorg/citra/citra_emu/NativeLibrary;->reloadCameraDevices()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "savedInstanceState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 245
    const-string v0, "isEmulationRunning"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationRunning:Z

    .line 246
    const-string v0, "isEmulationReady"

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationReady:Z

    .line 247
    const-string v0, "isRotationBlocked"

    iget-boolean v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 206
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->enableFullscreenImmersive()V

    .line 207
    iget-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationReady:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 209
    iput-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    .line 210
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->applyOrientationSettings()V

    .line 211
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getEmulationViewModel()Lorg/citra/citra_emu/viewmodel/EmulationViewModel;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/citra/citra_emu/viewmodel/EmulationViewModel;->setEmulationStarted(Z)V

    goto :goto_0

    .line 213
    :cond_0
    iget-boolean v0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    if-nez v0, :cond_1

    .line 214
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->applyOrientationSettings()V

    .line 217
    :cond_1
    :goto_0
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 238
    const-string v0, "isEmulationRunning"

    iget-boolean v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationRunning:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 239
    const-string v0, "isEmulationReady"

    iget-boolean v1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isEmulationReady:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 240
    const-string v0, "isRotationBlocked"

    iget-boolean p0, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->isRotationBlocked:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 221
    invoke-virtual {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->getSecondaryDisplayManager()Lorg/citra/citra_emu/display/SecondaryDisplay;

    move-result-object v0

    invoke-virtual {v0}, Lorg/citra/citra_emu/display/SecondaryDisplay;->releasePresentation()V

    .line 222
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 226
    invoke-direct {p0}, Lorg/citra/citra_emu/activities/EmulationActivity;->enableFullscreenImmersive()V

    .line 227
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public final setSecondaryDisplayManager(Lorg/citra/citra_emu/display/SecondaryDisplay;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    iput-object p1, p0, Lorg/citra/citra_emu/activities/EmulationActivity;->secondaryDisplayManager:Lorg/citra/citra_emu/display/SecondaryDisplay;

    return-void
.end method
