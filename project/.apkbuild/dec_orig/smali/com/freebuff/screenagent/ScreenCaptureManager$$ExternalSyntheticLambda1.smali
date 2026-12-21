.class public final synthetic Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

.field public final synthetic f$1:Landroid/hardware/display/VirtualDisplay;

.field public final synthetic f$2:Landroid/media/ImageReader;

.field public final synthetic f$3:Landroid/media/projection/MediaProjection;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/ScreenCaptureManager;Landroid/hardware/display/VirtualDisplay;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    iput-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$1:Landroid/hardware/display/VirtualDisplay;

    iput-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$2:Landroid/media/ImageReader;

    iput-object p4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$3:Landroid/media/projection/MediaProjection;

    iput-boolean p5, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$1:Landroid/hardware/display/VirtualDisplay;

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$2:Landroid/media/ImageReader;

    iget-object v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$3:Landroid/media/projection/MediaProjection;

    iget-boolean v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/freebuff/screenagent/ScreenCaptureManager;->lambda$releaseInternal$2$com-freebuff-screenagent-ScreenCaptureManager(Landroid/hardware/display/VirtualDisplay;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;Z)V

    return-void
.end method
