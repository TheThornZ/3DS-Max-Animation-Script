-- Set your output folder
outputFolder = "C:\\Exports\\saves\\"

-- Create the folder if it doesn't exist
if not doesFileExist outputFolder do makeDir outputFolder

-- Get proper frame number from animation range
startFrame = (animationRange.start as integer)
endFrame = startFrame + 10  -- <--- Only export 10 frames for testing

-- Loop over each frame
for f = startFrame to endFrame do
(
    sliderTime = f -- Set current frame

    -- Proper zero-padded frame number
    local frameNumber = formattedPrint f format:"04d"
    local filename = outputFolder + "frame_" + frameNumber + ".obj"

    format "Exporting frame % to %\n" f filename

    -- Export only selected objects
    exportFile filename #noPrompt selectedOnly:true using:Wavefront_OBJ_Export
)
