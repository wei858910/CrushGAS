class ACrushPlayerCharacter : ABaseCharacter
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;


    UPROPERTY(DefaultComponent, Category = "Camera")
    USpringArmComponent CameraBoom;
    default CameraBoom.TargetArmLength = 600.f;
    default CameraBoom.bUsePawnControlRotation = true;

    UPROPERTY(DefaultComponent, Category = "Camera", Attach = CameraBoom)
    UCameraComponent FollowCamera;

    default SetActorTickEnabled(false);
    default Mesh.VisibilityBasedAnimTickOption = EVisibilityBasedAnimTickOption::AlwaysTickPoseAndRefreshBones;

    default CapsuleComponent.SetCapsuleSize(42.f, 96.f);
    
    default bUseControllerRotationPitch = false;
    default bUseControllerRotationYaw = false;
    default bUseControllerRotationRoll = false;

    default CharacterMovement.bOrientRotationToMovement = true;
    default CharacterMovement.RotationRate = FRotator(0.f, 540.f, 0.f);  
    default CharacterMovement.JumpZVelocity = 500.f;
    default CharacterMovement.AirControl = 0.35f;
    default CharacterMovement.MaxWalkSpeed = 500.f;
    default CharacterMovement.MinAnalogWalkSpeed = 20.f;
    default CharacterMovement.BrakingDecelerationWalking = 2000.f;
    default CharacterMovement.BrakingDecelerationFalling = 1500.f;
    

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
    }
};