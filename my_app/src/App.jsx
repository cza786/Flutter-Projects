import React, { useState, createContext, useContext } from 'react';
import { Users, UserCheck, UserX, Sparkles, GraduationCap } from 'lucide-react';

// Student Model
class Student {
    constructor(id, name, isPresent = false) {
        this.id = id;
        this.name = name;
        this.isPresent = isPresent;
    }
}

// Create Context for Attendance Management
const AttendanceContext = createContext();

// Attendance Provider Component
const AttendanceProvider = ({ children }) => {
    const [students, setStudents] = useState([
        new Student(1, 'Emma Rodriguez', false),
        new Student(2, 'Liam Chen', false),
        new Student(3, 'Sophia Patel', false),
        new Student(4, 'Noah Johnson', false),
        new Student(5, 'Olivia Williams', false),
        new Student(6, 'Ethan Davis', false),
        new Student(7, 'Ava Martinez', false),
        new Student(8, 'Mason Thompson', false),
        new Student(9, 'Isabella Garcia', false),
        new Student(10, 'Lucas Anderson', false),
    ]);

    const toggleAttendance = (id) => {
        setStudents(prev =>
            prev.map(student =>
                student.id === id
                    ? { ...student, isPresent: !student.isPresent }
                    : student
            )
        );
    };

    const markAllAbsent = () => {
        setStudents(prev =>
            prev.map(student => ({ ...student, isPresent: false }))
        );
    };

    const getPresentCount = () => {
        return students.filter(s => s.isPresent).length;
    };

    return (
        <AttendanceContext.Provider
            value={{ students, toggleAttendance, markAllAbsent, getPresentCount }}
        >
            {children}
        </AttendanceContext.Provider>
    );
};

// Custom hook for using attendance context
const useAttendance = () => {
    const context = useContext(AttendanceContext);
    if (!context) {
        throw new Error('useAttendance must be used within AttendanceProvider');
    }
    return context;
};

// Header Component - Only listens to present count
const AttendanceHeader = () => {
    const { getPresentCount, students } = useAttendance();
    const presentCount = getPresentCount();
    const totalCount = students.length;
    const percentage = Math.round((presentCount / totalCount) * 100);

    return (
        <div className="bg-gradient-to-r from-purple-600 via-pink-600 to-red-600 text-white px-6 py-8 shadow-2xl">
            <div className="max-w-4xl mx-auto">
                <div className="flex items-center justify-between mb-4">
                    <div className="flex items-center gap-3">
                        <div className="bg-white/20 backdrop-blur-sm p-3 rounded-2xl">
                            <GraduationCap className="w-8 h-8" />
                        </div>
                        <div>
                            <h1 className="text-3xl font-bold tracking-tight">Attendance Tracker</h1>
                            <p className="text-purple-100 text-sm">Real-time classroom monitoring</p>
                        </div>
                    </div>
                    <Sparkles className="w-6 h-6 animate-pulse" />
                </div>

                <div className="grid grid-cols-3 gap-4 mt-6">
                    <div className="bg-white/10 backdrop-blur-md rounded-2xl p-4 border border-white/20">
                        <div className="flex items-center gap-2 mb-1">
                            <Users className="w-5 h-5" />
                            <span className="text-sm font-medium">Total</span>
                        </div>
                        <p className="text-3xl font-bold">{totalCount}</p>
                    </div>

                    <div className="bg-white/10 backdrop-blur-md rounded-2xl p-4 border border-white/20">
                        <div className="flex items-center gap-2 mb-1">
                            <UserCheck className="w-5 h-5" />
                            <span className="text-sm font-medium">Present</span>
                        </div>
                        <p className="text-3xl font-bold">{presentCount}</p>
                    </div>

                    <div className="bg-white/10 backdrop-blur-md rounded-2xl p-4 border border-white/20">
                        <div className="flex items-center gap-2 mb-1">
                            <Sparkles className="w-5 h-5" />
                            <span className="text-sm font-medium">Rate</span>
                        </div>
                        <p className="text-3xl font-bold">{percentage}%</p>
                    </div>
                </div>
            </div>
        </div>
    );
};

// Individual Student Row Component
const StudentRow = ({ student }) => {
    const { toggleAttendance } = useAttendance();

    return (
        <div
            className={`
        group relative overflow-hidden rounded-2xl p-5 mb-3
        transition-all duration-300 hover:scale-[1.02]
        ${student.isPresent
                    ? 'bg-gradient-to-r from-emerald-50 to-teal-50 border-2 border-emerald-300 shadow-lg shadow-emerald-200/50'
                    : 'bg-white border-2 border-gray-200 hover:border-purple-300 shadow-md'
                }
      `}
        >
            <div className="flex items-center justify-between">
                <div className="flex items-center gap-4">
                    <div
                        className={`
              w-12 h-12 rounded-full flex items-center justify-center font-bold text-lg
              transition-all duration-300
              ${student.isPresent
                                ? 'bg-gradient-to-br from-emerald-400 to-teal-500 text-white shadow-lg'
                                : 'bg-gradient-to-br from-purple-400 to-pink-400 text-white'
                            }
            `}
                    >
                        {student.name.charAt(0)}
                    </div>

                    <div>
                        <h3 className="text-lg font-semibold text-gray-800">{student.name}</h3>
                        <p className={`text-sm font-medium ${student.isPresent ? 'text-emerald-600' : 'text-gray-500'}`}>
                            {student.isPresent ? '✓ Present' : '○ Absent'}
                        </p>
                    </div>
                </div>

                <button
                    onClick={() => toggleAttendance(student.id)}
                    className={`
            relative w-16 h-8 rounded-full transition-all duration-300
            ${student.isPresent ? 'bg-emerald-500' : 'bg-gray-300'}
          `}
                >
                    <div
                        className={`
              absolute top-1 w-6 h-6 rounded-full bg-white shadow-md
              transition-all duration-300
              ${student.isPresent ? 'right-1' : 'left-1'}
            `}
                    />
                </button>
            </div>

            {student.isPresent && (
                <div className="absolute top-0 right-0 -mt-1 -mr-1">
                    <div className="bg-emerald-500 text-white px-3 py-1 rounded-full text-xs font-bold shadow-lg">
                        ✓
                    </div>
                </div>
            )}
        </div>
    );
};

// Student List Component
const StudentList = () => {
    const { students } = useAttendance();

    return (
        <div className="max-w-4xl mx-auto px-6 py-8">
            <div className="mb-6">
                <h2 className="text-2xl font-bold text-gray-800 mb-2">Student Roster</h2>
                <p className="text-gray-600">Tap the toggle to mark attendance</p>
            </div>

            <div className="space-y-0">
                {students.map((student) => (
                    <StudentRow key={student.id} student={student} />
                ))}
            </div>
        </div>
    );
};

// Floating Action Button
const FloatingActionButton = () => {
    const { markAllAbsent } = useAttendance();

    return (
        <button
            onClick={markAllAbsent}
            className="
        fixed bottom-8 right-8 
        bg-gradient-to-r from-red-500 to-pink-500 
        text-white p-5 rounded-full 
        shadow-2xl hover:shadow-red-500/50
        transform hover:scale-110 transition-all duration-300
        flex items-center gap-3 font-semibold
        group
      "
        >
            <UserX className="w-6 h-6" />
            <span className="max-w-0 overflow-hidden group-hover:max-w-xs transition-all duration-300">
                Mark All Absent
            </span>
        </button>
    );
};

// Main App Component
const AttendanceApp = () => {
    return (
        <AttendanceProvider>
            <div className="min-h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-red-50">
                <AttendanceHeader />
                <StudentList />
                <FloatingActionButton />
            </div>
        </AttendanceProvider>
    );
};

export default AttendanceApp;
