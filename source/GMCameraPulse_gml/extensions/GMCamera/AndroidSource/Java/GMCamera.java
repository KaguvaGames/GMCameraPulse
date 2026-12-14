package ${YYAndroidPackageName};

import com.gamemaker.GMCamera.GMCameraX;

/**
 * GMCamera on Android. The functions go straight to C++ (code_gen); this class only hands the runner's activity events
 * to GMCameraX, which runs CameraX.
 */
public final class GMCamera extends GMCameraInternal {

    public GMCamera() { GMCameraX.setActivitySource(() -> RunnerActivity.CurrentActivity); }

    @Override
    public void onResume() { GMCameraX.onActivityResumed(true); }

    @Override
    public void onPause() { GMCameraX.onActivityResumed(false); }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        GMCameraX.onPermissionResult(requestCode, permissions, grantResults);
    }
}
