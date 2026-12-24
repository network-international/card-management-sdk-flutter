package global.network.card_management_sdk

import ae.network.nicardmanagementsdk.api.interfaces.SuccessErrorResponse
import ae.network.nicardmanagementsdk.api.interfaces.ViewPinErrorResponse
import ae.network.nicardmanagementsdk.api.models.output.NIErrorResponse
import ae.network.nicardmanagementsdk.api.models.output.NISDKErrors
import ae.network.nicardmanagementsdk.api.models.output.NISuccessResponse
import ae.network.nicardmanagementsdk.api.models.output.ViewPinResponse
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.mockito.Mockito
import kotlin.test.Test

/*
 * Unit tests for the Kotlin portion of this plugin's implementation.
 *
 * Once you have built the plugin's example app, you can run these tests from the command
 * line by running `./gradlew testDebugUnitTest` in the `example/android/` directory, or
 * you can run them directly from IDEs that support JUnit such as Android Studio.
 */

internal class CardManagementSdkPluginTest {
    private val plugin = CardManagementSdkPlugin()
    private val result: MethodChannel.Result = Mockito.mock(MethodChannel.Result::class.java)

    @Test
    fun onMethodCall_unknownMethod_returnsNotImplemented() {
        plugin.onMethodCall(MethodCall("unknownMethod", null), result)

        Mockito.verify(result).notImplemented()
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPinStatus_success_returnsStatus() {
        plugin.replyWithPinStatus(result, SuccessErrorResponse(NISuccessResponse("OK"), null))

        Mockito.verify(result).success(mapOf("status" to "OK"))
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPinStatus_error_returnsSdkError() {
        val error = NIErrorResponse(NISDKErrors.NETWORK_ERROR, "Network Error")

        plugin.replyWithPinStatus(result, SuccessErrorResponse(null, error))

        Mockito.verify(result).error("NETWORK_ERROR", "Network Error", null)
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPinStatus_errorAndSuccess_returnsSdkError() {
        val error = NIErrorResponse(NISDKErrors.GENERAL_ERROR, "SDK General Error")

        plugin.replyWithPinStatus(result, SuccessErrorResponse(NISuccessResponse("OK"), error))

        Mockito.verify(result).error("GENERAL_ERROR", "SDK General Error", null)
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPinStatus_noSuccessOrError_returnsInvalidResponse() {
        plugin.replyWithPinStatus(result, SuccessErrorResponse(null, null))

        Mockito.verify(result).error("INVALID_RESPONSE", "Missing success result in response", null)
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPin_success_returnsPin() {
        plugin.replyWithPin(result, ViewPinErrorResponse(ViewPinResponse("test-pin-value"), null))

        Mockito.verify(result).success("test-pin-value")
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPin_error_returnsSdkError() {
        val error = NIErrorResponse(NISDKErrors.NETWORK_ERROR, "Network Error")

        plugin.replyWithPin(result, ViewPinErrorResponse(null, error))

        Mockito.verify(result).error("NETWORK_ERROR", "Network Error", null)
        Mockito.verifyNoMoreInteractions(result)
    }

    @Test
    fun replyWithPin_noPinOrError_returnsInvalidResponse() {
        plugin.replyWithPin(result, ViewPinErrorResponse(null, null))

        Mockito.verify(result).error("INVALID_RESPONSE", "Missing PIN in response", null)
        Mockito.verifyNoMoreInteractions(result)
    }
}
